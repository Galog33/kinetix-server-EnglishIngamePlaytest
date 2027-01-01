// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Windows that only OTClient has: what the powers of a player did and what
//! favors it.

use kinetix_game::{BonusKind, CreatureId, Power, PowerUse, WaitKind, World};
use kinetix_protocol::{
    self as protocol, BonusLine, BonusLineKind, ExtendedRequest, PowerKind, PowerLine,
};

use super::{Game, session::Session};

/// Least time between two answers to a client, in milliseconds. What changes
/// is told by itself.
const ANSWER_EVERY: u64 = 300;

impl Game {
    pub(super) fn answer_extended(&mut self, id: CreatureId, request: ExtendedRequest) {
        let request = match request {
            ExtendedRequest::Guild(request) => return self.act_on_guild(id, *request),
            ExtendedRequest::Sale(request) => return self.act_on_sale(id, *request),
            ExtendedRequest::Instance(request) => return self.act_on_instance(id, request),
            ExtendedRequest::Pass(request) => return self.act_on_pass(id, request),
            request => request,
        };
        let now = self.now();
        let mut clients = self.clients.get();
        let Some(session) = clients.by_player.get_mut(&id) else {
            return;
        };
        match request {
            ExtendedRequest::Hello => {
                if !std::mem::replace(&mut session.extended, true) {
                    session.write(protocol::extended_allowed);
                    self.greet_guild_window(id, session);
                    self.greet_sale_window(session);
                    super::instances::write_window(session, &self.world.borrow(), id);
                    super::passes::write_notice(session, &self.world.borrow(), id);
                }
            }
            ExtendedRequest::Bonuses if session.extended && now >= session.may_ask_at => {
                session.may_ask_at = now + ANSWER_EVERY;
                write_bonuses(session, &self.world.borrow(), id);
            }
            _ => {}
        }
    }
}

pub fn write_bonuses(session: &mut Session, world: &World, id: CreatureId) {
    if !session.extended {
        return;
    }
    let known = world.bonuses(id);
    let lines = known.iter().map(|bonus| BonusLine {
        kind: match bonus.kind {
            BonusKind::Event => BonusLineKind::Event,
            BonusKind::Potion => BonusLineKind::Potion,
            BonusKind::Wait(WaitKind::Potion) => BonusLineKind::PotionWait,
            BonusKind::Wait(WaitKind::Food) => BonusLineKind::FoodWait,
        },
        name: bonus.name,
        item: bonus.item,
        left: bonus.left,
        whole: bonus.whole,
    });
    session.write(|writer| protocol::bonuses(writer, lines));
}

pub fn write_powers(session: &mut Session, world: &World, uses: &[PowerUse]) {
    if !session.extended {
        return;
    }
    let lines = uses.iter().filter_map(|it| {
        let (kind, name) = match it.power {
            Power::Charm(charm) => (PowerKind::Charm, charm.name()),
            Power::Imbuement(number) => (PowerKind::Imbuement, &*world.imbuement(number)?.family),
            Power::Tier(tier) => (PowerKind::Tier, tier.name()),
        };
        Some(PowerLine {
            kind,
            name,
            times: it.times,
            amount: it.amount,
        })
    });
    session.write(|writer| protocol::powers_used(writer, lines));
}
