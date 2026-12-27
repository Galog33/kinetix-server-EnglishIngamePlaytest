// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Carries out what the staff decides about who broke the rules, and keeps
//! note of the commands it uses.

use std::net::IpAddr;

use kinetix_db::{Ban, LoadError, Present, Ruling};
use kinetix_game::{Creature, CreatureId, STAFF, Verdict};
use kinetix_protocol::Message;
use tokio::task::{JoinError, JoinSet};
use tracing::{error, info, warn};

use super::Game;
use crate::guests::house_of;

/// What the database made of it.
#[derive(Debug)]
pub enum Judged {
    Banned(CreatureId, Option<IpAddr>, Result<Ruling, LoadError>),
    Pardoned(CreatureId, String, Result<Option<bool>, LoadError>),
    /// Who may not be here any more, by what the website decided.
    Barred(Result<Present, LoadError>),
}

#[derive(Default)]
pub struct Court {
    pub trials: JoinSet<Judged>,
    /// When to ask next who may not be here any more.
    pub(super) looks_at: u64,
    is_looking: bool,
}

/// How often it asks, in milliseconds. The website bans and freezes accounts
/// without telling the server.
pub(super) const LOOKS_EVERY: u64 = 30_000;

impl Game {
    /// Sends to the database what the staff did and decided.
    pub(super) fn hold_court(&mut self) {
        self.look_for_barred();
        let mut world = self.world.borrow_mut();
        let deeds = world.take_deeds();
        let verdicts = world.take_verdicts();
        drop(world);
        for deed in deeds {
            info!("{} of the staff said: {}", deed.name, deed.words);
            self.storage.note_deed(kinetix_db::StaffDeed {
                character: deed.character,
                name: deed.name,
                words: deed.words,
                position: deed.position,
            });
        }
        for (id, verdict) in verdicts {
            match verdict {
                Verdict::Ban {
                    name,
                    days,
                    reason,
                    address,
                } => {
                    let address = match address.then(|| self.address_to_ban(&name)).transpose() {
                        Ok(address) => address,
                        Err(problem) => {
                            self.notify(id, problem);
                            continue;
                        }
                    };
                    let Some(by) = self.judge(id) else { continue };
                    let ban = self.storage.ban(Ban {
                        name,
                        days,
                        reason,
                        by,
                        address,
                    });
                    self.court
                        .trials
                        .spawn(async move { Judged::Banned(id, address, ban.await) });
                }
                Verdict::Pardon { name } => {
                    let pardon = self.storage.pardon(name.clone());
                    self.court
                        .trials
                        .spawn(async move { Judged::Pardoned(id, name, pardon.await) });
                }
            }
        }
    }

    fn look_for_barred(&mut self) {
        let now = self.now();
        if self.court.is_looking || now < self.court.looks_at {
            return;
        }
        self.court.looks_at = now + LOOKS_EVERY;
        let world = self.world.borrow();
        let mut present = Present::default();
        for id in self.everyone() {
            if let Some(player) = world.creature(id).and_then(Creature::player) {
                present.accounts.push(player.account);
                let address = player.address.filter(|_| player.rank < STAFF);
                present.addresses.extend(address.map(house_of));
            }
        }
        drop(world);
        if present.accounts.is_empty() {
            return;
        }
        self.court.is_looking = true;
        let barred = self.storage.barred(present);
        let trials = &mut self.court.trials;
        trials.spawn(async move { Judged::Barred(barred.await) });
    }

    /// Sends away who plays from an account or, if not of the staff, from an
    /// address.
    fn send_away(&mut self, barred: &Present) {
        let banned = self.those(|player| {
            let address = player.address.map(house_of);
            let is_barred = address.is_some_and(|address| barred.addresses.contains(&address));
            barred.accounts.contains(&player.account) || (is_barred && player.rank < STAFF)
        });
        for id in banned {
            info!(
                "{} may not play any more and was sent away",
                self.name_of(id)
            );
            if let Some(session) = self.remove(id) {
                session.end();
            }
        }
    }

    /// Who decides, by number and rank.
    fn judge(&self, id: CreatureId) -> Option<(u32, u8)> {
        let world = self.world.borrow();
        let player = world.creature(id)?.player()?;
        Some((player.character, player.rank))
    }

    /// Where someone plays from, if banning it keeps none of the staff out.
    fn address_to_ban(&self, name: &str) -> Result<IpAddr, &'static str> {
        let world = self.world.borrow();
        let who = world.player_named(name);
        let player = who.and_then(|id| world.creature(id)?.player());
        let address = player.and_then(|player| player.address).map(house_of);
        let address = address.ok_or("Only who is in the game has an address to be banned.")?;
        drop(world);
        let shared = self
            .those(|player| player.rank >= STAFF && player.address.map(house_of) == Some(address));
        if shared.is_empty() {
            Ok(address)
        } else {
            Err("Someone of the staff plays from the same address.")
        }
    }

    fn those(&self, is_one: impl Fn(&kinetix_game::Player) -> bool) -> Vec<CreatureId> {
        let world = self.world.borrow();
        let mut everyone = self.everyone();
        everyone.retain(|&id| {
            let player = world.creature(id).and_then(Creature::player);
            player.is_some_and(&is_one)
        });
        everyone
    }

    pub(super) fn finish_trial(&mut self, done: Result<Judged, JoinError>) {
        let (id, text) = match done {
            Ok(Judged::Barred(barred)) => {
                self.court.is_looking = false;
                return match barred {
                    Ok(barred) => self.send_away(&barred),
                    Err(problem) => warn!("could not see who was banned: {problem}"),
                };
            }
            Ok(Judged::Banned(id, address, ruling)) => (id, self.finish_ban(address, ruling)),
            Ok(Judged::Pardoned(id, name, pardoned)) => {
                let text = match pardoned {
                    Ok(Some(true)) => format!("{name} may come in again."),
                    Ok(Some(false)) => format!("{name} was not banned."),
                    Ok(None) => NOBODY.into(),
                    Err(problem) => not_now(&problem),
                };
                (id, text)
            }
            Err(problem) => {
                self.court.is_looking = false;
                return error!("a decision of the staff was lost: {problem}");
            }
        };
        self.clients.get().message(id, Message::Look, &text);
    }

    /// Whoever was banned leaves, even if who decided it is gone.
    fn finish_ban(&mut self, address: Option<IpAddr>, ruling: Result<Ruling, LoadError>) -> String {
        match ruling {
            Ok(Ruling::Banned {
                account,
                name,
                days,
            }) => {
                self.send_away(&Present {
                    accounts: vec![account],
                    addresses: address.into_iter().collect(),
                });
                match days {
                    0 => format!("{name} is banned for good."),
                    1 => format!("{name} is banned for one day."),
                    _ => format!("{name} is banned for the next {days} days."),
                }
            }
            Ok(Ruling::BannedForGood { name }) => format!("{name} is banned for good already."),
            Ok(Ruling::TooHigh) => "You cannot ban someone of your rank or above.".into(),
            Ok(Ruling::Nobody) => NOBODY.into(),
            Err(problem) => not_now(&problem),
        }
    }
}

const NOBODY: &str = "A character with this name does not exist.";

fn not_now(problem: &LoadError) -> String {
    warn!("a ban could not be changed: {problem}");
    "This is not possible right now. Please try again later.".into()
}
