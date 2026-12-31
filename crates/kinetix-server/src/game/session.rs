// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

use std::collections::HashMap;

use kinetix_core::Position;
use kinetix_game::{Channel, Creature, CreatureId, Page, World};
use kinetix_protocol::{Farewell, Knowledge, MAX_PAYLOAD, Shift, Writer, sees};
use tokio::sync::mpsc;

use super::{SessionId, guilds::GuildWindow, sales::SaleWindow, session_ended, social::Shown};

/// Creatures the client remembers at once.
/// ASSUMED(15.40): the limit used by Canary; the official one is unknown.
const MAX_KNOWN: usize = 1300;

/// Whose eyes a client sees with.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Sight {
    Own,
    /// Those of another player, who has the rest of it as a guest. What the
    /// own body would see is not written.
    Of(CreatureId),
    /// The part of the client of this one that shows what another sees.
    Guest(CreatureId),
}

/// The game's side of a connected client.
#[derive(Debug)]
pub struct Session {
    pub id: SessionId,
    pub sight: Sight,
    /// Those of the staff who see what this client sees. Hardly ever anyone,
    /// and then each message is still made only once.
    pub guests: Vec<Session>,
    outbox: mpsc::Sender<Vec<u8>>,
    pending: Vec<u8>,
    keeping_up: bool,
    /// How the client takes places in a copy of the map for the original.
    shift: Shift,
    pub known: Known,
    /// Chat channels the client has open.
    pub channels: Vec<Channel>,
    /// Whether the client lists the imbuements of what is worn.
    pub tracks_imbuements: bool,
    /// Characters of others it was shown, by their number in the database.
    pub shown: HashMap<u32, Shown>,
    /// The last page shown, which may be reported.
    pub page: Option<Page>,
    /// Whether it is OTClient, which has windows the official one does not.
    pub extended: bool,
    /// When what those windows show may be asked for again.
    pub may_ask_at: u64,
    pub guild_window: GuildWindow,
    pub sale_window: SaleWindow,
    pub instances: super::instances::InstanceNews,
    pub pass_window: super::passes::PassWindow,
}

impl Session {
    pub fn new(id: SessionId, outbox: mpsc::Sender<Vec<u8>>) -> Self {
        Self {
            id,
            sight: Sight::Own,
            guests: Vec::new(),
            outbox,
            pending: Vec::new(),
            keeping_up: true,
            shift: Shift::default(),
            known: Known::default(),
            channels: Vec::new(),
            tracks_imbuements: false,
            shown: HashMap::new(),
            page: None,
            extended: false,
            may_ask_at: 0,
            guild_window: GuildWindow::default(),
            sale_window: SaleWindow::default(),
            instances: super::instances::InstanceNews::default(),
            pass_window: super::passes::PassWindow::default(),
        }
    }

    /// Whether the client has a channel open.
    pub fn is_in(&self, channel: u16) -> bool {
        self.channels.iter().any(|it| it.number() == channel)
    }

    /// A second way to the same client, for what `whom` sees there.
    pub fn guest(&self, whom: CreatureId, known: Known) -> Self {
        let mut guest = Self::new(self.id, self.outbox.clone());
        guest.sight = Sight::Guest(whom);
        guest.known = known;
        guest.shift = self.shift;
        guest
    }

    /// Tells how the client sees places from now on.
    pub fn shift(&mut self, shift: Shift) {
        self.shift = shift;
        for guest in &mut self.guests {
            guest.shift = shift;
        }
    }

    /// Adds messages to the next frame that are only for this client. Whoever
    /// watches it does not get them: private talks, windows, what it owns.
    pub fn write(&mut self, write: impl FnOnce(&mut Writer)) {
        if matches!(self.sight, Sight::Guest(_)) {
            return;
        }
        let mut writer = Writer::shifted(self.shift);
        write(&mut writer);
        self.append(&writer);
    }

    /// Like [`write`](Self::write), for what is on the screen: also for those
    /// who watch, and not for who is watching someone else.
    pub fn show(&mut self, write: impl FnOnce(&mut Writer)) {
        if matches!(self.sight, Sight::Of(_)) {
            return;
        }
        let mut writer = Writer::shifted(self.shift);
        write(&mut writer);
        self.append(&writer);
        for guest in &mut self.guests {
            guest.append(&writer);
        }
    }

    /// Like [`show`](Self::show), for messages that show creatures. Each client
    /// knows others, so that it is written again for each.
    pub fn show_seen(&mut self, write: impl Fn(&mut Writer, &mut Known)) {
        if matches!(self.sight, Sight::Of(_)) {
            return;
        }
        self.append_seen(&write);
        for guest in &mut self.guests {
            guest.append_seen(&write);
        }
    }

    fn append_seen(&mut self, write: &impl Fn(&mut Writer, &mut Known)) {
        let mut writer = Writer::shifted(self.shift);
        write(&mut writer, &mut self.known);
        self.append(&writer);
    }

    /// Like [`show`](Self::show), only for clients that know this creature.
    pub fn show_known(&mut self, number: u32, write: impl Fn(&mut Writer)) {
        self.show_seen(|writer, known| {
            if known.has(number) {
                write(writer);
            }
        });
    }

    /// Tells something about what is on the screen, which also reaches who is
    /// watching someone else: it may be the answer to a command.
    pub fn tell(&mut self, write: impl FnOnce(&mut Writer)) {
        match self.sight {
            Sight::Of(_) => self.write(write),
            Sight::Own | Sight::Guest(_) => self.show(write),
        }
    }

    fn append(&mut self, writer: &Writer) {
        // A message never crosses frames.
        if self.pending.len() + writer.as_bytes().len() > MAX_PAYLOAD {
            self.flush();
        }
        self.pending.extend_from_slice(writer.as_bytes());
    }

    /// Hands the frame over. False if the client is gone or too slow.
    pub fn flush(&mut self) -> bool {
        if !self.pending.is_empty() {
            let frame = std::mem::take(&mut self.pending);
            self.keeping_up &= self.outbox.try_send(frame).is_ok();
        }
        self.keeping_up
    }

    /// Sends the client back to the character list and disconnects it.
    pub fn end(self) {
        self.close(Farewell::Left);
    }

    /// The same, for who went to train.
    pub fn end_to_train(self) {
        self.close(Farewell::Trains);
    }

    /// The same, for who is on sale now.
    pub fn end_to_be_sold(self) {
        self.close(Farewell::OnSale);
    }

    fn close(mut self, why: Farewell) {
        self.write(|writer| session_ended(writer, why));
        self.flush();
    }
}

/// Creatures already described to the client, by the number it knows.
#[derive(Debug, Default)]
pub struct Known {
    creatures: HashMap<u32, CreatureId>,
}

impl Known {
    /// Whether the client can be told about it by its number alone.
    #[must_use]
    pub fn has(&self, number: u32) -> bool {
        self.creatures.contains_key(&number)
    }

    /// The client will be told about it as if for the first time.
    pub fn forget(&mut self, number: u32) {
        self.creatures.remove(&number);
    }

    /// Registers a creature about to be shown to someone at `viewer`.
    pub fn meet(
        &mut self,
        number: u32,
        id: CreatureId,
        world: &World,
        viewer: Position,
    ) -> Knowledge {
        match self.creatures.insert(number, id) {
            Some(before) if before == id => return Knowledge::Known,
            // The same player after a new login, maybe with another look.
            Some(_) => return Knowledge::New { forget: number },
            None => {}
        }
        if self.creatures.len() <= MAX_KNOWN {
            return Knowledge::New { forget: 0 };
        }
        let gone = self.creatures.iter().find(|&(&other, &id)| {
            other != number
                && !world
                    .creature(id)
                    .map(Creature::position)
                    .is_some_and(|position| sees(viewer, position))
        });
        let forget = gone.map_or(0, |(&other, _)| other);
        self.creatures.remove(&forget);
        Knowledge::New { forget }
    }
}
