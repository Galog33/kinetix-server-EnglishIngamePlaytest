// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The staff sees what a player sees, live.
//!
//! The client stays connected and is told that it is now the other player, as
//! if it had just come in with it. From then on that player's session writes
//! to it as well, through a guest. The body of who watches stays in the world,
//! with a session that only writes what is not on the screen. While nobody
//! watches, all this costs is an empty list for each client.

use kinetix_game::{Creature, CreatureId, MAX_WINDOWS, World};
use kinetix_protocol::{ClientMessage, Speech, container_closed, target_lost};

use super::{
    Game,
    clients::Sessions,
    session::{Session, Sight},
    view,
};

const GONE: &str = "The player you were watching is gone. You are back.";
const UNSEEN: &str = "This player cannot be watched now.";
const SILENT: &str =
    "You are watching someone. Say /spy cancel to come back before you speak around you.";

impl Sessions {
    /// Whom a player watches.
    fn watched_by(&self, id: CreatureId) -> Option<CreatureId> {
        match self.by_player.get(&id)?.sight {
            Sight::Of(whom) => Some(whom),
            Sight::Own | Sight::Guest(_) => None,
        }
    }

    /// Those who watch a player.
    fn watchers_of(&self, id: CreatureId) -> Vec<CreatureId> {
        let guests = self.by_player.get(&id).map_or(&[][..], |it| &it.guests);
        let watchers = guests.iter().filter_map(|guest| match guest.sight {
            Sight::Guest(by) => Some(by),
            Sight::Own | Sight::Of(_) => None,
        });
        watchers.collect()
    }

    /// Takes out the part of the client of `id` that shows another player.
    fn take_guest(&mut self, id: CreatureId) -> Option<(CreatureId, Session)> {
        let whom = self.watched_by(id)?;
        let guests = &mut self.by_player.get_mut(&whom)?.guests;
        let index = guests.iter().position(|it| it.sight == Sight::Guest(id))?;
        Some((whom, guests.swap_remove(index)))
    }

    /// Shows to the client of `id` what `whom` sees. False if nobody sees
    /// through these eyes now.
    fn watch(&mut self, world: &World, id: CreatureId, whom: CreatureId) -> bool {
        let target = self.by_player.get(&whom);
        if id == whom || target.is_none_or(|it| it.sight != Sight::Own) {
            return false;
        }
        let mut guest = match self.take_guest(id) {
            Some((before, mut guest)) => {
                leave_scene(&mut guest, world, before);
                guest
            }
            None => {
                let Some(session) = self.by_player.get_mut(&id) else {
                    return false;
                };
                leave_scene(session, world, id);
                // In order: what it was told so far goes first.
                session.flush();
                session.sight = Sight::Of(whom);
                let known = std::mem::take(&mut session.known);
                session.guest(id, known)
            }
        };
        forget(&mut guest, world, whom);
        view::write_scene(&mut guest, world, whom, false);
        for window in (0..).take(MAX_WINDOWS) {
            view::write_window(&mut guest, world, whom, window);
        }
        if let Some(target) = self.by_player.get_mut(&whom) {
            target.guests.push(guest);
        }
        true
    }

    /// Shows to the client of `id` what its own body sees again. False if that
    /// is what it shows.
    fn come_back(&mut self, world: &World, id: CreatureId) -> bool {
        let Some((whom, mut guest)) = self.take_guest(id) else {
            return false;
        };
        leave_scene(&mut guest, world, whom);
        forget(&mut guest, world, id);
        // Through the guest, which leaves out what the client never lost.
        view::write_scene(&mut guest, world, id, false);
        guest.flush();
        if let Some(session) = self.by_player.get_mut(&id) {
            session.known = guest.known;
            session.sight = Sight::Own;
        }
        true
    }
}

/// The client is about to be another player: the one it was leaves its screen
/// first, along with the windows it had open.
fn leave_scene(session: &mut Session, world: &World, id: CreatureId) {
    view::write_stop(session, world, id);
    session.show(target_lost);
    for window in (0..).take(MAX_WINDOWS) {
        session.show(|writer| container_closed(writer, window));
    }
    if let (Some(creature), Some(index)) = (world.creature(id), world.stack_index(id)) {
        view::write_removal(session, creature.position(), index);
    }
    forget(session, world, id);
}

/// The client has to hear of a creature anew, since whether it is the
/// player's own changes.
fn forget(session: &mut Session, world: &World, id: CreatureId) {
    if let Some(number) = world.creature(id).map(Creature::number) {
        session.known.forget(number);
    }
}

impl Game {
    /// Does what the staff asked about watching. Everything that happened was
    /// already told, so that a client gets the world as it is now.
    pub(super) fn meet_watches(&mut self) {
        let asked = self.world.borrow_mut().take_watches();
        for (id, whom) in asked {
            match whom {
                Some(whom) => self.watch(id, whom),
                None => self.come_back(id, "You are back."),
            }
        }
    }

    fn watch(&mut self, id: CreatureId, whom: CreatureId) {
        // Nobody watches who watches: there would be nothing to see.
        for watcher in self.watchers_of(id) {
            self.come_back(watcher, GONE);
        }
        let world = self.world.borrow();
        let mut clients = self.clients.get();
        let seen = clients.watch(&world, id, whom);
        let still_watches = clients.watched_by(id).is_some();
        drop(clients);
        let name = world.creature(whom).map(|it| it.name.to_string());
        drop(world);
        self.world.borrow_mut().set_watching(id, still_watches);
        match name.filter(|_| seen) {
            Some(name) => self.notify(
                id,
                &format!("You are watching {name}. Say /spy cancel to come back."),
            ),
            None => self.notify(id, UNSEEN),
        }
    }

    fn come_back(&mut self, id: CreatureId, why: &str) {
        let came = self.clients.get().come_back(&self.world.borrow(), id);
        self.world.borrow_mut().set_watching(id, false);
        if came {
            self.notify(id, why);
        }
    }

    fn watchers_of(&self, id: CreatureId) -> Vec<CreatureId> {
        self.clients.get().watchers_of(id)
    }

    /// The client of a player is about to go, or the player itself: ends what
    /// it watches, and sends back those who watch it. To be called while the
    /// player is still in the world and everything was told.
    pub(super) fn end_watching(&mut self, id: CreatureId) {
        for watcher in self.watchers_of(id) {
            self.come_back(watcher, GONE);
        }
        if self.world.borrow().is_watching(id) {
            self.come_back(id, "You are back.");
        }
    }

    /// What is left of a message of someone who may be watching another. The
    /// body does nothing meanwhile: only talks far from it and commands go on.
    pub(super) fn heed_watcher(
        &self,
        id: CreatureId,
        message: ClientMessage,
    ) -> Option<ClientMessage> {
        let mut clients = self.clients.get();
        let Some(whom) = clients.watched_by(id) else {
            return Some(message);
        };
        match message {
            // The client already drew the step.
            ClientMessage::Walk(_) | ClientMessage::FollowPath(_) => {
                let target = clients.by_player.get_mut(&whom);
                let mut guests = target.into_iter().flat_map(|it| &mut it.guests);
                if let Some(guest) = guests.find(|it| it.sight == Sight::Guest(id)) {
                    view::write_stop(guest, &self.world.borrow(), whom);
                }
                None
            }
            ClientMessage::Talk {
                speech: Speech::Say | Speech::Whisper | Speech::Yell | Speech::Npc,
                ref text,
                ..
            } if !text.trim_start().starts_with(['/', '!']) => {
                drop(clients);
                self.notify(id, SILENT);
                None
            }
            ClientMessage::Talk { .. }
            | ClientMessage::Ping
            | ClientMessage::Extended(_)
            | ClientMessage::Quit
            | ClientMessage::Dialog(_)
            | ClientMessage::ListChannels
            | ClientMessage::OpenChannel(_)
            | ClientMessage::CloseChannel(_)
            | ClientMessage::OpenPrivate(_)
            | ClientMessage::OpenOwnChannel
            | ClientMessage::InviteToChannel { .. } => Some(message),
            _ => None,
        }
    }
}
