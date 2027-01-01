// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The window of OTClient for copies of a hunt.

use kinetix_data::zones::ZoneKind;
use kinetix_game::{Creature, CreatureId, InstanceGood, InstanceRefusal, MessageKind, World};
use kinetix_protocol::{
    self as protocol, InstanceDay, InstanceHunt, InstanceOffer, InstanceRequest, InstanceWindow,
};

use super::{Game, session::Session};

/// Least time between two requests of a client, in milliseconds.
const ASK_EVERY: u64 = 300;

impl Game {
    pub(super) fn act_on_instance(&mut self, id: CreatureId, request: InstanceRequest) {
        let now = self.now();
        {
            let mut clients = self.clients.get();
            let Some(session) = clients.by_player.get_mut(&id) else {
                return;
            };
            // The client asks for the day by itself: that must not cost the player the click that comes next.
            let state = &mut session.instances;
            let may_ask_at = if request == InstanceRequest::Day {
                &mut state.may_read_at
            } else {
                &mut state.may_ask_at
            };
            if !session.extended || now < *may_ask_at {
                return;
            }
            *may_ask_at = now + ASK_EVERY;
        }
        if let InstanceRequest::Room(chosen) = request {
            return self.scripts.choose_room(id, chosen, now);
        }
        if request == InstanceRequest::Day {
            let mut clients = self.clients.get();
            if let Some(session) = clients.by_player.get_mut(&id) {
                let world = self.world.borrow();
                session.instances.day = None;
                write_window(session, &world, id);
                write_hunts(session, &world);
                super::trade::write_money(session, &world, id);
            }
            return;
        }
        let mut world = self.world.borrow_mut();
        let problem = match request {
            InstanceRequest::Enter => world.enter_instance(id).err().map(|it| it.to_string()),
            InstanceRequest::Leave => {
                world.leave_instance(id);
                None
            }
            InstanceRequest::Hours(price) => {
                let bought = world.buy_in_instance(id, InstanceGood::Hours, price);
                bought.err().map(|it| it.to_string())
            }
            InstanceRequest::Experience(price) => {
                let bought = world.buy_in_instance(id, InstanceGood::Experience, price);
                bought.err().map(|it| it.to_string())
            }
            InstanceRequest::Day | InstanceRequest::Room(_) => None,
        };
        if let Some(problem) = problem {
            world.tell(id, MessageKind::Failure, &problem);
            // What it shows may be what made it ask in vain.
            world.tell_once(kinetix_game::GameEvent::InstanceNews { id });
        }
    }
}

/// Shows what there is to know of the hunt that a player is at the edge of, or
/// in a copy of.
pub fn write_window(session: &mut Session, world: &World, id: CreatureId) {
    if !session.extended {
        return;
    }
    write_day(session, world, id);
    let view = world.instance_view(id);
    let ground = view.and_then(|view| world.instance_grounds().get(view.ground));
    let (Some(view), Some(ground)) = (view, ground) else {
        if std::mem::take(&mut session.instances.is_shown) {
            session.write(|writer| protocol::instance_window(writer, None));
        }
        return;
    };
    session.instances.is_shown = true;
    let area = ground.zone.number;
    if view.is_inside && !session.instances.known.contains(&area) {
        session.instances.known.push(area);
        let mut tiles: Vec<_> = ground.shape.tiles().collect();
        tiles.sort_unstable_by_key(|at| (at.z, at.y, at.x));
        session.write(|writer| protocol::instance_area(writer, area, tiles));
    }
    let problem = view.refusal.map(|it| it.to_string());
    let wait = match view.refusal {
        Some(InstanceRefusal::Again(seconds)) => seconds,
        _ => 0,
    };
    let time = view.time;
    let loss = world.instance_rules.time.experience_loss;
    let window = InstanceWindow {
        is_inside: view.is_inside,
        has_hours: ground.zone.kind == ZoneKind::Hunt,
        area,
        name: &ground.zone.name,
        left: time.left,
        whole: time.whole,
        losses: (if time.is_worse { loss } else { 0 }, view.loot_loss),
        wait,
        problem: problem.as_deref(),
    };
    session.write(|writer| protocol::instance_window(writer, Some(window)));
}

/// Tells what a character has today, if that is not what its client knows. A
/// server without such hunts has nothing to tell.
fn write_day(session: &mut Session, world: &World, id: CreatureId) {
    let has_hunts = world
        .instance_grounds()
        .iter()
        .any(|ground| ground.zone.kind == ZoneKind::Hunt);
    let player = world.creature(id).and_then(Creature::player);
    let Some(player) = player.filter(|_| has_hunts) else {
        return;
    };
    let (time, rules) = (world.instance_time(id), &world.instance_rules);
    let offer = |good, bought, prices: &[u32]| InstanceOffer {
        bought,
        prices: prices.to_vec(),
        is_sold: world.instance_price(id, good).is_some(),
    };
    // The first one, against losing the others in a fight, is not asked for.
    let owned = player.blessings.iter().skip(1).enumerate();
    let owned = owned.filter(|&(_, &amount)| amount > 0);
    let day = InstanceDay {
        left: time.left,
        whole: time.whole,
        loss: rules.time.experience_loss,
        loot_loss: rules.hunt_loot_loss(),
        is_worse: time.is_worse,
        goods: [
            offer(InstanceGood::Hours, time.hours_bought, &rules.prices.hours),
            offer(
                InstanceGood::Experience,
                time.experience_bought,
                &rules.prices.experience,
            ),
        ],
        blessings: owned.fold(0, |bits, (at, _)| bits | 1 << at),
        needed: rules.hunt_blessings(),
    };
    if session.instances.day.as_ref() != Some(&day) {
        session.write(|writer| protocol::instance_day(writer, &day));
        session.instances.day = Some(day);
    }
}

/// Tells which hunts have copies and where they are.
fn write_hunts(session: &mut Session, world: &World) {
    let grounds = world.instance_grounds().iter();
    let hunts = grounds.filter(|ground| ground.zone.kind == ZoneKind::Hunt);
    let hunts = hunts.map(|ground| InstanceHunt {
        name: &ground.zone.name,
        at: ground.middle,
        loot_loss: world.instance_rules.loot_loss(&ground.zone),
    });
    session.write(|writer| protocol::instance_hunts(writer, hunts));
}

pub fn write_crossing(session: &mut Session, world: &World, id: CreatureId) {
    let here = world.creature(id).map(Creature::position);
    if session.extended
        && let Some(here) = here
    {
        let is_inside = world.instance_at(here).is_some();
        session.write(|writer| protocol::instance_crossed(writer, is_inside));
    }
}

/// Asks a leader where to fight a boss. The official client has no window for
/// it, so there it is done in words.
pub fn write_rooms(
    session: &mut Session,
    boss: Option<Box<str>>,
    problems: [Option<Box<str>>; 2],
    has_difficulty: bool,
) {
    if session.extended {
        let problems = [&problems[0], &problems[1]].map(Option::as_deref);
        session.write(|writer| {
            protocol::instance_rooms(writer, boss.as_deref(), problems, has_difficulty);
        });
    } else if boss.is_some() {
        let text = "Say !instance to fight in an instance, or !instance room for the common room.";
        session.tell(|writer| protocol::message(writer, protocol::Message::Event, text));
    }
}

/// What a client was told of the copies of the map.
#[derive(Debug, Default)]
pub struct InstanceNews {
    may_ask_at: u64,
    may_read_at: u64,
    is_shown: bool,
    day: Option<InstanceDay>,
    /// Areas whose tiles it has.
    known: Vec<u16>,
}
