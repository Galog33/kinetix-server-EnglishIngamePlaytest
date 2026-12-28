// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Console operations run on the game thread, using the same world and scripts as clients.

use std::{
    collections::{BTreeMap, BTreeSet, VecDeque},
    net::Ipv4Addr,
};

use kinetix_data::items::Extra;

use kinetix_db::Pass;
use kinetix_game::{Creature, CreatureId, Demand, Gate, RaidRefusal};
use kinetix_protocol::{Dialog, DialogAnswer, Message, Speech};
use tokio::sync::{mpsc, oneshot};

use super::{Game, SAVE_EVERY, SessionId};
use crate::admin::{Action, HELP, Reply};

// Network sessions count upwards from zero. Reserve the last identifier for the local console.
const CONSOLE: SessionId = SessionId(u64::MAX);
const IDLE_TIMEOUT: u64 = 15 * 60 * 1000;

pub(super) struct Actor {
    name: String,
    account: u32,
    attaching: Option<oneshot::Sender<Reply>>,
    last_activity: u64,
}

pub(super) struct Capture {
    pub id: CreatureId,
    messages: VecDeque<String>,
    dialog: Option<(u32, Vec<u8>, Vec<u8>)>,
}

impl Capture {
    fn new(id: CreatureId) -> Self {
        Self {
            id,
            messages: VecDeque::new(),
            dialog: None,
        }
    }

    pub fn push(&mut self, text: &str) {
        self.messages.push_back(text.chars().take(16_000).collect());
        while self.messages.len() > 200
            || self.messages.iter().map(String::len).sum::<usize>() > 256 * 1024
        {
            self.messages.pop_front();
        }
    }

    pub fn popup(&mut self, message: &[u8]) {
        // Canary popupFYI: opcode 0x15, little-endian 16-bit string length, UTF-8 text.
        if let [0x15, low, high, text @ ..] = message
            && usize::from(u16::from_le_bytes([*low, *high])) == text.len()
        {
            self.push(&String::from_utf8_lossy(text));
        }
    }

    pub fn show_dialog(&mut self, dialog: &Dialog<'_>) {
        let options: Vec<_> = dialog
            .choices
            .iter()
            .map(|(number, text)| format!("  {number}: {text}"))
            .collect();
        let buttons: Vec<_> = dialog
            .buttons
            .iter()
            .map(|(number, text)| format!("  {number}: {text}"))
            .collect();
        self.dialog = Some((
            dialog.number,
            dialog.buttons.iter().map(|(number, _)| *number).collect(),
            dialog.choices.iter().map(|(number, _)| *number).collect(),
        ));
        self.push(&format!(
            "{}\n{}\nChoices:\n{}\nButtons:\n{}\nReply with /dialog <button>, [choice].",
            dialog.title,
            dialog.text,
            options.join("\n"),
            buttons.join("\n")
        ));
    }

    fn answer_dialog(&mut self, button: u8, choice: u8) -> Option<DialogAnswer> {
        let (number, buttons, choices) = self.dialog.as_ref()?;
        if !buttons.contains(&button) || (!choices.is_empty() && !choices.contains(&choice)) {
            return None;
        }
        let answer = DialogAnswer {
            number: *number,
            button,
            choice,
        };
        self.dialog = None;
        Some(answer)
    }

    fn take(&mut self) -> String {
        self.messages.drain(..).collect::<Vec<_>>().join("\n")
    }
}

fn inventory_counts(world: &kinetix_game::World, id: CreatureId) -> BTreeMap<u16, u64> {
    let mut counts = BTreeMap::new();
    for look in world.carried(id) {
        let stackable = world
            .item_types()
            .get(look.type_id)
            .is_some_and(|kind| kind.extra == Extra::Count);
        *counts.entry(look.type_id).or_default() +=
            if stackable { u64::from(look.count) } else { 1 };
    }
    counts
}

impl Game {
    pub(super) fn admin(&mut self, action: Action, reply: oneshot::Sender<Reply>) {
        let response = match action {
            Action::Help => Reply::ok(HELP),
            Action::Status => {
                let world = self.world.borrow();
                Reply::ok(format!(
                    "World: {} | Gate: {:?} | Players: {} | Monsters: {} | Console actor: {}",
                    world.name,
                    world.gate(),
                    world.players().count(),
                    world.monster_count(),
                    self.console
                        .as_ref()
                        .map_or("none", |actor| actor.name.as_str())
                ))
            }
            Action::Online => {
                let world = self.world.borrow();
                let console = self.players.get(&CONSOLE).copied();
                let mut names: Vec<_> = world
                    .players()
                    .map(|(id, creature)| {
                        let position = creature.position();
                        let level = creature.player().map_or(0, |player| player.level);
                        let headless = if Some(id) == console {
                            " [console]"
                        } else {
                            ""
                        };
                        format!(
                            "{} (level {level}) at {}, {}, {}{headless}",
                            creature.name, position.x, position.y, position.z
                        )
                    })
                    .collect();
                names.sort_unstable();
                let total = names.len();
                Reply::ok(format!("{total} online:\n{}", names.join("\n")))
            }
            Action::Save => {
                self.console_saves.push(reply);
                return;
            }
            Action::Clean => {
                let removed = self.world.borrow_mut().clean_map();
                Reply::ok(format!("Cleaned {removed} items from the map."))
            }
            Action::CountMonsters => Reply::ok(format!(
                "There are {} monsters in the world.",
                self.world.borrow().monster_count()
            )),
            Action::Broadcast(text) => {
                let ids: Vec<_> = self.players.values().copied().collect();
                let mut clients = self.clients.get();
                for id in &ids {
                    clients.message(*id, Message::Administrator, &text);
                }
                Reply::ok(format!(
                    "Broadcast sent to {} connected players.",
                    ids.len()
                ))
            }
            Action::Gate(gate) => {
                self.world.borrow_mut().set_gate(gate);
                Reply::ok(match gate {
                    Gate::Open => "Server is now open.",
                    Gate::Closed => "Server is now closed to non-staff.",
                    Gate::Maintenance => "Server is in maintenance mode.",
                })
            }
            Action::Shutdown => {
                self.world.borrow_mut().demand(Demand::Shutdown);
                Reply::ok("Shutdown requested. The game will finish saving before it exits.")
            }
            Action::ListRaids(filter) => {
                let filter = filter.to_lowercase();
                let world = self.world.borrow();
                let mut list: Vec<_> = world
                    .raids()
                    .filter(|raid| raid.raid.name.to_lowercase().contains(&filter))
                    .map(|raid| {
                        let when = if raid.is_running {
                            "running now".into()
                        } else if let Some(seconds) = raid.starts_in {
                            format!(
                                "in {}d {}h {}m {}s",
                                seconds / 86_400,
                                seconds / 3600 % 24,
                                seconds / 60 % 60,
                                seconds % 60
                            )
                        } else {
                            "only when called / not yet scheduled".into()
                        };
                        format!("{}: {when}", raid.raid.name)
                    })
                    .collect();
                list.sort_unstable();
                if list.is_empty() {
                    Reply::error("No such raid exists.")
                } else {
                    Reply::ok(list.join("\n"))
                }
            }
            Action::Raid(name) => match self.world.borrow_mut().start_raid(&name) {
                Ok(()) => Reply::ok(format!("Raid started: {name}.")),
                Err(RaidRefusal::Unknown) => Reply::error("No such raid exists."),
                Err(RaidRefusal::AlreadyComing) => Reply::error("That raid is already running."),
            },
            Action::Attach(pass) => {
                self.console_attach(pass, reply);
                return;
            }
            Action::Detach => {
                self.console_detach(reply);
                return;
            }
            Action::ActorState => self.console_actor_state(),
            Action::Face(direction) => {
                if let Some(&id) = self.players.get(&CONSOLE) {
                    self.world.borrow_mut().turn(id, direction);
                    self.console_actor_state()
                } else {
                    Reply::error("No console GOD is attached.")
                }
            }
            Action::Dialog { button, choice } => self.console_dialog(button, choice),
            Action::Output => Reply::ok(self.console_output()),
            Action::Execute(words) => self.console_execute(&words),
            Action::AttachName(_) => Reply::error("Character lookup was not completed."),
        };
        let _ = reply.send(response);
    }

    /// Prevent a client login from replacing an attached or loading console actor.
    pub(super) fn console_blocks_login(&self, session: SessionId, account: u32) -> bool {
        session != CONSOLE
            && self
                .console
                .as_ref()
                .is_some_and(|actor| actor.account == account)
    }

    /// The console uses a real GOD selected by the operator. Never take over an
    /// already connected account, and never manufacture a character or rank.
    fn console_attach(&mut self, pass: Pass, reply: oneshot::Sender<Reply>) {
        if self.console.is_some() {
            let _ = reply.send(Reply::error(
                "A console actor is already attached. Use /detach first.",
            ));
            return;
        }
        let busy = self.everyone().iter().any(|&id| {
            self.world
                .borrow()
                .creature(id)
                .and_then(Creature::player)
                .is_some_and(|player| player.account == pass.account)
        }) || self.arrivals.contains_key(&pass.account);
        if pass.rank != 6 || busy {
            let _ = reply.send(Reply::error(
                "A GOD account must be offline before attaching.",
            ));
            return;
        }
        let (outbox, mut inbox) = mpsc::channel(128);
        // Discard binary client packets. Text and book replies are captured at
        // the audience before they are encoded, including asynchronous replies.
        tokio::spawn(async move { while inbox.recv().await.is_some() {} });
        self.console = Some(Actor {
            name: pass.name.clone(),
            account: pass.account,
            attaching: Some(reply),
            last_activity: self.now(),
        });
        self.arrive(CONSOLE, pass, Ipv4Addr::LOCALHOST.into(), outbox);
    }

    pub(super) fn console_tick(&mut self, now: u64) {
        let Some(actor) = self.console.as_mut() else {
            return;
        };
        let id = self.players.get(&CONSOLE).copied();
        if let Some(id) = id {
            if let Some(reply) = actor.attaching.take() {
                self.world.borrow_mut().hide(id, true);
                self.clients.get().console = Some(Capture::new(id));
                actor.last_activity = now;
                let _ = reply.send(Reply::ok(format!(
                    "Attached {} as a hidden GOD. Type !commands to list the actual commands.",
                    actor.name
                )));
            } else if now.saturating_sub(actor.last_activity) >= IDLE_TIMEOUT {
                self.world.borrow_mut().send_away(id);
                self.clients.get().console = None;
                self.console = None;
            }
        } else if !self.arrivals.contains_key(&actor.account) {
            if let Some(reply) = actor.attaching.take() {
                let _ = reply.send(Reply::error("The character could not log in."));
            }
            self.clients.get().console = None;
            self.console = None;
        }
    }

    fn console_detach(&mut self, reply: oneshot::Sender<Reply>) {
        let Some(actor) = self.console.take() else {
            let _ = reply.send(Reply::ok("No GOD is attached."));
            return;
        };
        self.clients.get().console = None;
        if let Some(answer) = actor.attaching {
            let _ = answer.send(Reply::error("Console attach cancelled."));
            self.handle(super::Command::Leave { session: CONSOLE });
        }
        if let Some(&id) = self.players.get(&CONSOLE) {
            self.world.borrow_mut().send_away(id);
            self.let_go();
            let saved = self.storage.confirm_saves();
            tokio::spawn(async move {
                let result = if saved.await {
                    Reply::ok("Console GOD logged out and saved.")
                } else {
                    Reply::error("Console GOD logged out, but persistence could not be confirmed.")
                };
                let _ = reply.send(result);
            });
        } else {
            let _ = reply.send(Reply::ok("Console GOD detached."));
        }
    }

    fn console_output(&self) -> String {
        self.clients
            .get()
            .console
            .as_mut()
            .map_or_else(String::new, Capture::take)
    }

    fn console_actor_state(&mut self) -> Reply {
        let now = self.now();
        if let Some(actor) = self.console.as_mut() {
            actor.last_activity = now;
        }
        let world = self.world.borrow();
        let Some(creature) = self
            .players
            .get(&CONSOLE)
            .and_then(|&id| world.creature(id))
        else {
            return Reply::error("No console GOD is attached.");
        };
        let (position, direction) = (creature.position(), creature.direction());
        let front = position.step(direction).map_or_else(
            || "outside the world".into(),
            |at| format!("{}, {}, {}", at.x, at.y, at.z),
        );
        Reply::ok(format!(
            "{} at {}, {}, {}, facing {:?}. Tile in front: {front}.",
            creature.name, position.x, position.y, position.z, direction
        ))
    }

    fn console_dialog(&mut self, button: u8, choice: u8) -> Reply {
        let Some(&id) = self.players.get(&CONSOLE) else {
            return Reply::error("No console GOD is attached.");
        };
        let answer = self
            .clients
            .get()
            .console
            .as_mut()
            .and_then(|capture| capture.answer_dialog(button, choice));
        let Some(answer) = answer else {
            return Reply::error("No matching dialog is open, or that button/choice is invalid.");
        };
        if !self.act_at_desk(id, answer) {
            return Reply::error("That dialog requires the game client.");
        }
        let now = self.now();
        if let Some(actor) = self.console.as_mut() {
            actor.last_activity = now;
        }
        Reply::ok("Dialog answer submitted. Further replies appear automatically.")
    }

    fn console_execute(&mut self, words: &str) -> Reply {
        let Some(&id) = self.players.get(&CONSOLE) else {
            return Reply::error("Character-dependent command. Use /attach <GOD character> first.");
        };
        let word = words.split_whitespace().next().unwrap_or("");
        if word != "/reports" {
            match self.scripts.command_available(word) {
                None => {
                    return Reply::error("No registered command with that name. Use !commands.");
                }
                Some(false) => {
                    return Reply::error(
                        "The registered command is unavailable because a script dependency is missing.",
                    );
                }
                Some(true) => {}
            }
        }
        let now = self.now();
        if let Some(actor) = self.console.as_mut() {
            actor.last_activity = now;
        }
        // The normal chat/command path performs rank and parameter checking and
        // writes the usual staff audit. It also handles the native /reports.
        self.world.borrow_mut().note_activity(id);
        let (before, carried, monsters) = {
            let world = self.world.borrow();
            (
                world.creature(id).map(Creature::position),
                inventory_counts(&world, id),
                matches!(word, "/m" | "/s" | "/r" | "/spawn").then(|| world.monster_count()),
            )
        };
        self.talk(id, Speech::Say, words, kinetix_core::SpellAim::Unsaid);
        self.scripts.settle(now);
        let mut text = self.console_output();
        let world = self.world.borrow();
        let after = world.creature(id).map(Creature::position);
        if let Some(at) = after.filter(|at| Some(*at) != before) {
            text.push_str(&format!("\nPosition: {}, {}, {}.", at.x, at.y, at.z));
        }
        let current = inventory_counts(&world, id);
        let kinds: BTreeSet<_> = carried.keys().chain(current.keys()).copied().collect();
        for kind in kinds {
            let before = carried.get(&kind).copied().unwrap_or(0);
            let after = current.get(&kind).copied().unwrap_or(0);
            if before != after {
                text.push_str(&format!(
                    "\nCarried {} ({}): {before} -> {after}.",
                    world.item_types().name(kind),
                    kind
                ));
            }
        }
        if let Some(before) = monsters {
            let after = world.monster_count();
            if before != after {
                text.push_str(&format!("\nMonsters in the world: {before} -> {after}."));
            }
        }
        Reply::ok(if text.is_empty() {
            "Command dispatched. Further replies appear automatically.".into()
        } else {
            text
        })
    }

    /// Queue the same complete game save as a normal save, but wait for the
    /// storage worker to confirm it. Do not split mail still being resolved.
    pub(super) fn console_save(&mut self, now: u64) {
        if self.console_saves.is_empty() || !self.finds.is_empty() {
            return;
        }
        let everyone = self.everyone();
        self.save_together(everyone, true, false, Vec::new());
        self.world_saved_at = now;
        for (when, _) in &mut self.saves {
            *when = now + SAVE_EVERY;
        }
        let saved = self.storage.confirm_saves();
        let replies = std::mem::take(&mut self.console_saves);
        tokio::spawn(async move {
            let ok = saved.await;
            for reply in replies {
                let response = if ok {
                    Reply::ok("Characters and world saved. Storage confirmed the save.")
                } else {
                    Reply::error("The storage could not confirm the save. Check the server log.")
                };
                let _ = reply.send(response);
            }
        });
    }
}
