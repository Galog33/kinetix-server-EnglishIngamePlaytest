// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! One connected client: login, and messages between the socket and the game.

use std::{
    net::{IpAddr, SocketAddr},
    sync::atomic::{AtomicU64, Ordering},
    time::{Duration, SystemTime, UNIX_EPOCH},
};

use kinetix_db::{Bar, Database, LoginError, Pass};
use kinetix_net::{ConnectionError, HandshakeConfig, Incoming, Outgoing, accept};
use kinetix_protocol::{ClientMessage, GameLogin, Writer, login_refused, login_wait, ping};
use tokio::{
    net::TcpStream,
    sync::{Semaphore, mpsc},
    time::{Instant, MissedTickBehavior, interval, timeout},
};
use tracing::{debug, info, warn};

use crate::{
    game::{Command, RUSH, SessionId, after_rush},
    guests::house_of,
};

const PING_EVERY: Duration = Duration::from_secs(5);
/// A live client answers pings, so silence this long means it is gone.
const SILENCE_LIMIT: Duration = Duration::from_secs(60);
/// Time a client has to be told that it has to wait.
const DOORSTEP: Duration = Duration::from_secs(5);
/// Messages waiting for a slow client before it is dropped.
const OUTBOX: usize = 256;
/// Messages accepted from a client in a second; nobody plays that fast.
const MESSAGES_PER_SECOND: u32 = 100;

/// What every connection needs.
#[derive(Debug)]
pub struct Services {
    pub handshake: HandshakeConfig,
    pub database: Database,
    pub game: mpsc::Sender<Command>,
    /// Places for who did not say who it is yet, fewer than for players.
    pub strangers: Semaphore,
    /// Places for who comes when there is no other, only to be told to wait.
    pub doorstep: Semaphore,
}

fn next_session() -> SessionId {
    static NEXT_SESSION: AtomicU64 = AtomicU64::new(1);
    SessionId(NEXT_SESSION.fetch_add(1, Ordering::Relaxed))
}

/// Tells a client there is no connection for to come back in a moment, instead
/// of closing without a word. Who it is is not looked up: the database may be
/// what everybody waits for.
///
/// # Errors
/// Fails if the connection breaks or the client sends something invalid.
pub async fn turn_away(
    stream: TcpStream,
    address: SocketAddr,
    services: &Services,
) -> Result<(), ConnectionError> {
    let Ok(_place) = services.doorstep.try_acquire() else {
        debug!("{address} refused: too many are logging in");
        return Ok(());
    };
    debug!("{address} told to wait: too many are logging in");
    let told = async {
        let (_, connection) = accept(stream, &services.handshake).await?;
        let mut outgoing = connection.outgoing;
        let seconds = after_rush(next_session());
        outgoing.send(&login_wait(RUSH, seconds)).await?;
        outgoing.close().await
    };
    timeout(DOORSTEP, told)
        .await
        .map_err(|_| ConnectionError::TimedOut)?
}

/// Serves a client until it leaves.
///
/// # Errors
/// Fails if the connection breaks or the client sends something invalid.
pub async fn serve(
    stream: TcpStream,
    address: SocketAddr,
    services: &Services,
) -> Result<(), ConnectionError> {
    let Ok(stranger) = services.strangers.try_acquire() else {
        return turn_away(stream, address, services).await;
    };
    let (login, connection) = accept(stream, &services.handshake).await?;
    let mut outgoing = connection.outgoing;
    let pass = match authenticate(&login, address.ip(), &services.database).await {
        Ok(pass) => pass,
        Err(reason) => {
            info!("{address} refused as {:?}: {reason}", login.character);
            outgoing.send(&login_refused(&reason)).await?;
            return outgoing.close().await;
        }
    };
    drop(stranger);
    info!("{address} asks to enter as {:?}", pass.name);

    let session = next_session();
    let (outbox, messages) = mpsc::channel(OUTBOX);
    let enter = Command::Enter {
        session,
        pass,
        address: address.ip(),
        outbox,
    };
    if services.game.send(enter).await.is_err() {
        return outgoing.close().await;
    }
    // Sending ends when the game lets the client go; receiving, when the
    // client goes by itself. Either one ends the connection.
    let result = tokio::select! {
        result = send_all(outgoing, messages) => result,
        result = receive_all(connection.incoming, session, &services.game) => result,
    };
    // Fails only when the game is already closed.
    let _ = services.game.send(Command::Leave { session }).await;
    result
}

/// What the client shows to who may not come in.
fn why_barred(bar: &Bar, now: i64) -> String {
    let (whose, reason, until) = match bar {
        Bar::Account { reason, until } => ("Your account", reason, *until),
        Bar::Address { reason, until } => ("Your IP address", reason, *until),
        Bar::Frozen => {
            return "Your account is frozen while our team looks into it.\n\n\
                    Please see your account page on the website."
                .to_owned();
        }
    };
    let time = if until <= 0 {
        "permanently banned".to_owned()
    } else {
        let hours = until.saturating_sub(now).max(0) / 3600 + 1;
        format!("banned for {hours} more hours")
    };
    format!("{whose} has been {time}.\n\nReason specified:\n{reason}")
}

async fn authenticate(
    login: &GameLogin,
    address: IpAddr,
    database: &Database,
) -> Result<Pass, String> {
    if !login.is_supported_version() {
        return Err("Only client version 15.40 is supported.".into());
    }
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .ok()
        .and_then(|elapsed| i64::try_from(elapsed.as_secs()).ok())
        .unwrap_or(i64::MAX);
    database
        .authorize(&login.session.0, &login.character, house_of(address), now)
        .await
        .map_err(|error| match error {
            LoginError::InvalidSession => {
                "Your session has expired. Please log in again.".to_owned()
            }
            LoginError::NoSuchCharacter => "Your character could not be loaded.".to_owned(),
            LoginError::Barred(bar) => why_barred(&bar, now),
            LoginError::NameLocked => "Your character has been namelocked.".to_owned(),
            LoginError::Database(error) => {
                warn!("could not check {:?}: {error}", login.character);
                "The server could not load your character. Please try again later.".to_owned()
            }
        })
}

async fn send_all(
    mut outgoing: Outgoing,
    mut messages: mpsc::Receiver<Vec<u8>>,
) -> Result<(), ConnectionError> {
    let mut pings = interval(PING_EVERY);
    pings.set_missed_tick_behavior(MissedTickBehavior::Delay);
    // The first tick is immediate, and the client is not in the world yet.
    pings.tick().await;
    loop {
        tokio::select! {
            message = messages.recv() => match message {
                Some(message) => outgoing.send(&message).await?,
                None => return outgoing.close().await,
            },
            _ = pings.tick() => {
                let mut writer = Writer::default();
                ping(&mut writer);
                outgoing.send(writer.as_bytes()).await?;
            }
        }
    }
}

async fn receive_all(
    mut incoming: Incoming,
    session: SessionId,
    game: &mpsc::Sender<Command>,
) -> Result<(), ConnectionError> {
    let mut second = Instant::now();
    let mut received = 0;
    loop {
        let payload = timeout(SILENCE_LIMIT, incoming.receive())
            .await
            .map_err(|_| ConnectionError::TimedOut)??;
        if second.elapsed() >= Duration::from_secs(1) {
            second = Instant::now();
            received = 0;
        }
        received += 1;
        if received > MESSAGES_PER_SECOND {
            return Err(ConnectionError::Flood);
        }
        let message = match ClientMessage::parse(payload)? {
            ClientMessage::PingBack => continue,
            message => message,
        };
        if game
            .send(Command::Input { session, message })
            .await
            .is_err()
        {
            return Ok(());
        }
    }
}
