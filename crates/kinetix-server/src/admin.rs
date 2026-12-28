// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Authenticated, local-only console. All world changes go through the game thread.

use std::{
    ffi::OsStr,
    io::{self, BufRead, Write},
    net::SocketAddr,
    sync::Arc,
    time::Duration,
};

use anyhow::{Context, Result};
use kinetix_core::Direction;
use kinetix_db::{Database, Pass};
use kinetix_game::Gate;
use serde::{Deserialize, Serialize};
use tokio::{
    io::{AsyncReadExt, AsyncWriteExt},
    net::{TcpListener, TcpStream},
    sync::{Semaphore, mpsc, oneshot},
    time::{sleep, timeout},
};
use tracing::{info, warn};

use crate::{config::Admin, game::Command};

const REQUEST_LIMIT: u64 = 4096;
const RESPONSE_LIMIT: u64 = 512 * 1024;
const WAIT: Duration = Duration::from_secs(60);

pub const HELP: &str = "Local Kinetix administration
/help                       Show this help
/status                     World state, players and monsters
/online                     List online players and positions
/save                       Save characters and world, wait for the storage
/clean                      Remove loose ground items using Kinetix's clean rules
/countmonsters              Count monsters
/broadcast <text>           Send an administrator message to everyone
/openserver                 Open the world
/closeserver [maintenance|shutdown]  Close, maintain or save and stop game
/shutdown                   Save and stop the game server
/listraid [name]            List raids and their next start
/raid <name>                Start an existing raid
/attach <GOD character>     Load an existing GOD without opening a game client
/detach                     Save and log out the console character
/dialog <button>, [choice]  Answer the last report dialog using its shown numbers
/actor                      Show attached GOD position and facing
/face <north|east|south|west>  Set facing for commands using the tile in front
!commands                   List the real commands after attaching
/anything or !anything      Run the registered command as the attached GOD
/exit                       Exit the console (detaches an actor opened here)

The attached character supplies position, inventory and rank. Normal command
arguments, access checks and messages are retained. Character-dependent
commands require /attach. Text and book replies appear in the console.
Commands that use interactive game windows may still require a game client.";

#[derive(Debug)]
pub enum Action {
    Help,
    Status,
    Online,
    Save,
    Clean,
    CountMonsters,
    Broadcast(String),
    Gate(Gate),
    Shutdown,
    ListRaids(String),
    Raid(String),
    AttachName(String),
    Attach(Pass),
    Detach,
    ActorState,
    Face(Direction),
    Dialog { button: u8, choice: u8 },
    Output,
    Execute(String),
}

impl Action {
    pub fn parse(words: &str) -> std::result::Result<Self, String> {
        let words = words.trim();
        if words.is_empty() || words.chars().count() > 255 || words.chars().any(char::is_control) {
            return Err("Enter a command of 1–255 characters without control characters.".into());
        }
        let (word, args) = words.split_once(' ').unwrap_or((words, ""));
        let args = args.trim();
        let name = word.trim_start_matches('/').to_ascii_lowercase();
        let no_args = args.is_empty();
        let action = match name.as_str() {
            "help" if no_args => Self::Help,
            "status" if no_args => Self::Status,
            "online" if no_args => Self::Online,
            "save" if no_args => Self::Save,
            "clean" if no_args => Self::Clean,
            "countmonsters" if no_args => Self::CountMonsters,
            "broadcast" if !no_args => Self::Broadcast(args.into()),
            "broadcast" => return Err("Usage: /broadcast <text>".into()),
            "open" | "openserver" if no_args => Self::Gate(Gate::Open),
            "close" | "closeserver" => match args.to_ascii_lowercase().as_str() {
                "" | "closed" => Self::Gate(Gate::Closed),
                "maintenance" => Self::Gate(Gate::Maintenance),
                "shutdown" => Self::Shutdown,
                _ => return Err("Usage: /closeserver [closed|maintenance|shutdown]".into()),
            },
            "shutdown" if no_args => Self::Shutdown,
            "listraid" => Self::ListRaids(args.into()),
            "raid" if !no_args => Self::Raid(args.into()),
            "raid" => return Err("Usage: /raid <name>".into()),
            "attach" if !no_args => Self::AttachName(args.into()),
            "attach" => return Err("Usage: /attach <GOD character>".into()),
            "detach" if no_args => Self::Detach,
            "actor" if no_args => Self::ActorState,
            "face" => Self::Face(match args.to_ascii_lowercase().as_str() {
                "north" | "n" => Direction::North,
                "east" | "e" => Direction::East,
                "south" | "s" => Direction::South,
                "west" | "w" => Direction::West,
                _ => return Err("Usage: /face <north|east|south|west>".into()),
            }),
            "dialog" => {
                let (button, choice) = args.split_once(',').unwrap_or((args, "0"));
                let button = button
                    .trim()
                    .parse()
                    .map_err(|_| "Usage: /dialog <button>, [choice]")?;
                let choice = choice
                    .trim()
                    .parse()
                    .map_err(|_| "Usage: /dialog <button>, [choice]")?;
                Self::Dialog { button, choice }
            }
            "output" if no_args => Self::Output,
            _ if words.starts_with('/') || words.starts_with('!') => Self::Execute(words.into()),
            _ => {
                return Err(
                    "Unknown console command. Use /help or a registered / or ! command.".into(),
                );
            }
        };
        Ok(action)
    }
}

#[derive(Debug, Serialize, Deserialize)]
pub struct Reply {
    pub ok: bool,
    pub message: String,
}

impl Reply {
    pub fn ok(text: impl Into<String>) -> Self {
        Self {
            ok: true,
            message: text.into(),
        }
    }

    pub fn error(text: impl Into<String>) -> Self {
        Self {
            ok: false,
            message: text.into(),
        }
    }
}

#[derive(Serialize, Deserialize)]
struct Request {
    token: String,
    command: String,
}

/// A length-limited, EOF-terminated JSON message on a loopback connection.
/// Each request is authenticated independently. There are no HTTP routes.
async fn read_packet(stream: &mut TcpStream, limit: u64) -> Result<Vec<u8>> {
    let mut data = Vec::new();
    stream.take(limit + 1).read_to_end(&mut data).await?;
    anyhow::ensure!(data.len() as u64 <= limit, "console message too large");
    Ok(data)
}

fn authenticates(expected: &str, supplied: &str) -> bool {
    expected.len() == supplied.len()
        && expected
            .bytes()
            .zip(supplied.bytes())
            .fold(0, |diff, (a, b)| diff | (a ^ b))
            == 0
}

async fn answer(
    stream: &mut TcpStream,
    token: &str,
    game: &mpsc::WeakSender<Command>,
    database: &Database,
) -> Reply {
    let packet = match timeout(Duration::from_secs(5), read_packet(stream, REQUEST_LIMIT)).await {
        Ok(Ok(packet)) => packet,
        _ => return Reply::error("Invalid or incomplete request."),
    };
    let Ok(request) = serde_json::from_slice::<Request>(&packet) else {
        return Reply::error("Invalid request.");
    };
    if !authenticates(token, &request.token) {
        return Reply::error("Authentication failed.");
    }
    let mut action = match Action::parse(&request.command) {
        Ok(action) => action,
        Err(problem) => return Reply::error(problem),
    };
    if !matches!(action, Action::Output) {
        info!(command = %request.command, "local admin command");
    }
    if let Action::AttachName(name) = action {
        action = match database.console_pass(&name).await {
            Ok(Some(pass)) => Action::Attach(pass),
            Ok(None) => return Reply::error("No active GOD character with that name."),
            Err(problem) => {
                warn!("console character lookup failed: {problem}");
                return Reply::error("Could not look up the character.");
            }
        };
    }
    let Some(game) = game.upgrade() else {
        return Reply::error("The game server is stopping.");
    };
    let (reply, result) = oneshot::channel();
    if !matches!(
        timeout(
            Duration::from_secs(5),
            game.send(Command::Admin { action, reply })
        )
        .await,
        Ok(Ok(()))
    ) {
        return Reply::error("The game thread is not accepting commands.");
    }
    match timeout(WAIT, result).await {
        Ok(Ok(reply)) => reply,
        _ => Reply::error(
            "No confirmation from the game. The command may have been accepted; do not retry mutations blindly.",
        ),
    }
}

pub async fn serve(
    listener: TcpListener,
    token: String,
    game: mpsc::WeakSender<Command>,
    database: Database,
) {
    let token: Arc<str> = token.into();
    let slots = Arc::new(Semaphore::new(4));
    loop {
        let Ok((mut stream, peer)) = listener.accept().await else {
            sleep(Duration::from_millis(100)).await;
            continue;
        };
        if !peer.ip().is_loopback() {
            continue;
        }
        let Ok(slot) = Arc::clone(&slots).try_acquire_owned() else {
            continue;
        };
        let (token, game, database) = (Arc::clone(&token), game.clone(), database.clone());
        tokio::spawn(async move {
            let _slot = slot;
            let response = answer(&mut stream, &token, &game, &database).await;
            if let Ok(bytes) = serde_json::to_vec(&response) {
                let _ = timeout(Duration::from_secs(5), stream.write_all(&bytes)).await;
            }
        });
    }
}

async fn ask(address: SocketAddr, token: &str, command: &str) -> Result<Reply> {
    let mut stream = timeout(Duration::from_secs(5), TcpStream::connect(address))
        .await
        .context("connection timed out")?
        .context("could not connect to Kinetix admin. Is the server running?")?;
    let request = Request {
        token: token.to_owned(),
        command: command.to_owned(),
    };
    stream.write_all(&serde_json::to_vec(&request)?).await?;
    stream.shutdown().await?;
    let response = timeout(
        WAIT + Duration::from_secs(5),
        read_packet(&mut stream, RESPONSE_LIMIT),
    )
    .await
    .context("no response from Kinetix admin")??;
    Ok(serde_json::from_slice(&response)?)
}

fn print_reply(reply: &Reply) {
    if !reply.message.is_empty() {
        println!("{}{}", if reply.ok { "" } else { "Error: " }, reply.message);
    }
}

/// Interactive or single-command client. The secret never appears on the command line.
pub async fn console(config: Admin, rest: &[&OsStr]) -> Result<()> {
    let token: Arc<str> = config.token()?.into();
    let address = config.listen;
    if !rest.is_empty() {
        let words = rest
            .iter()
            .map(|word| word.to_string_lossy())
            .collect::<Vec<_>>()
            .join(" ");
        let reply = ask(address, &token, &words).await?;
        print_reply(&reply);
        anyhow::ensure!(reply.ok, "command was refused");
        return Ok(());
    }

    print_reply(&ask(address, &token, "/status").await?);
    println!("Type /help for commands. Type /attach <GOD character> for all character commands.");
    let polling_token = Arc::clone(&token);
    let polling = tokio::spawn(async move {
        loop {
            sleep(Duration::from_millis(350)).await;
            if let Ok(reply) = ask(address, &polling_token, "/output").await
                && reply.ok
                && !reply.message.is_empty()
            {
                println!("\n{}", reply.message);
            }
        }
    });
    let stdin = io::stdin();
    let mut attached_here = false;
    loop {
        print!("kinetix> ");
        io::stdout().flush()?;
        let mut line = String::new();
        if stdin.lock().read_line(&mut line)? == 0 {
            break;
        }
        let command = line.trim();
        if matches!(
            command.to_ascii_lowercase().as_str(),
            "exit" | "/exit" | "quit" | "/quit"
        ) {
            break;
        }
        if command.is_empty() {
            continue;
        }
        match ask(address, &token, command).await {
            Ok(reply) => {
                if reply.ok {
                    let word = command
                        .split_whitespace()
                        .next()
                        .unwrap_or("")
                        .trim_start_matches('/');
                    if word.eq_ignore_ascii_case("attach") {
                        attached_here = true;
                    } else if word.eq_ignore_ascii_case("detach") {
                        attached_here = false;
                    }
                }
                print_reply(&reply);
            }
            Err(problem) => eprintln!("{problem:#}"),
        }
    }
    polling.abort();
    if attached_here && let Ok(reply) = ask(address, &token, "/detach").await {
        print_reply(&reply);
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn only_the_exact_token_authenticates() {
        let token = "a".repeat(64);
        assert!(authenticates(&token, &token));
        assert!(!authenticates(&token, &"a".repeat(63)));
        assert!(!authenticates(&token, &format!("{}b", "a".repeat(63))));
        let config = Admin {
            listen: "0.0.0.0:7181".parse().unwrap(),
            token_file: "not-needed".into(),
        };
        assert!(config.token().is_err());
    }

    #[test]
    fn keeps_native_command_arguments_and_distinguishes_console_commands() {
        assert!(matches!(Action::parse("/save"), Ok(Action::Save)));
        assert!(
            matches!(Action::parse("/save 5"), Ok(Action::Execute(words)) if words == "/save 5")
        );
        assert!(
            matches!(Action::parse("/attach Local Adventurer"), Ok(Action::AttachName(name)) if name == "Local Adventurer")
        );
        assert!(
            matches!(Action::parse("/addmoney Edo, 1000"), Ok(Action::Execute(words)) if words == "/addmoney Edo, 1000")
        );
        assert!(matches!(Action::parse("!commands"), Ok(Action::Execute(_))));
        assert!(matches!(
            Action::parse("/closeserver maintenance"),
            Ok(Action::Gate(Gate::Maintenance))
        ));
        assert!(Action::parse("/broadcast").is_err());
        assert!(Action::parse("plain chat").is_err());
    }
}
