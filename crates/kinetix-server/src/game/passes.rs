// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The window of the battle pass, which only OTClient has.

use kinetix_data::{
    catalog::Service,
    pass::{Game as Prey, Gift, Goal, MissionKind, PassRules, Rank, Track},
};
use kinetix_game::{BattlePass, CreatureId, PassTime, PrizeView, World};
use kinetix_protocol::{PassRequest, WindowAnswer, pass_answer};

use super::{Game, allowance::Allowance, session::Session};

const RANKS: [Rank; 4] = [Rank::Daily, Rank::Bronze, Rank::Silver, Rank::Gold];

/// What a client was told of the battle pass.
#[derive(Debug, Default)]
pub struct PassWindow {
    pub allowance: Allowance,
    /// The chests that wait, once it was told that there is a pass.
    told: Option<usize>,
}

/// Tells whether there is a battle pass for a player and how many chests wait
/// for it, if that is not what its client knows.
pub fn write_notice(session: &mut Session, world: &World, id: CreatureId) {
    if !session.extended {
        return;
    }
    let waiting = world.waiting_chests(id);
    if std::mem::replace(&mut session.pass_window.told, waiting) == waiting {
        return;
    }
    let mut answer = WindowAnswer::new("notice");
    answer.flag(waiting.is_some());
    answer.field(waiting.unwrap_or(0));
    session.write(|writer| pass_answer(writer, &answer));
}

impl Game {
    pub(super) fn act_on_pass(&mut self, id: CreatureId, request: PassRequest) {
        let now = self.now();
        let verb = request.verb();
        {
            let mut clients = self.clients.get();
            let Some(session) = clients.by_player.get_mut(&id) else {
                return;
            };
            if !session.extended {
                return;
            }
            if !session.pass_window.allowance.take(now) {
                let answer = problem(verb, "You are too fast. Try again in a moment.");
                return session.write(|writer| pass_answer(writer, &answer));
            }
        }
        let mut answers = Vec::new();
        {
            let mut world = self.world.borrow_mut();
            let done = act(&mut world, id, &request);
            match done {
                Ok(done) => answers.extend(done),
                Err(reason) => answers.push(problem(verb, &reason)),
            }
            if request == PassRequest::Open {
                answers.extend(prizes(&world, id));
            }
            // What one has just got is not sold to it again.
            if matches!(request, PassRequest::Open | PassRequest::Buy { .. }) {
                answers.extend(shop(&world, id));
            }
            answers.push(state(&mut world, id));
        }
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            for answer in &answers {
                session.write(|writer| pass_answer(writer, answer));
            }
        }
    }
}

fn problem(verb: &str, reason: &str) -> WindowAnswer {
    let mut answer = WindowAnswer::new("problem");
    answer.field(verb).field(reason);
    answer
}

/// Does what a player asked for, and tells what there is to tell.
fn act(
    world: &mut World,
    id: CreatureId,
    request: &PassRequest,
) -> Result<Option<WindowAnswer>, String> {
    let mut done = WindowAnswer::new("done");
    done.field(request.verb());
    match request {
        PassRequest::Open | PassRequest::Look => return Ok(None),
        PassRequest::Collect { level, is_premium } => {
            world.note_activity(id);
            let track = if *is_premium {
                Track::Premium
            } else {
                Track::Free
            };
            let opened = world.open_chest(id, *level, track);
            opened.map_err(|it| it.to_string())?;
            done.field(level).flag(*is_premium);
        }
        PassRequest::CollectAll => {
            world.note_activity(id);
            let opened = world.open_all_chests(id).map_err(|it| it.to_string())?;
            done.field(opened);
        }
        PassRequest::Exchange { week, key, price } => {
            world.note_activity(id);
            world.exchange_mission(id, *week, key, *price)?;
        }
        PassRequest::Buy { place, price } => {
            world.note_activity(id);
            let bought = world.buy_with_points(id, (*place).into(), *price);
            bought.map_err(|it| it.to_string())?;
        }
    }
    Ok(Some(done))
}

/// Everything that changes while one plays. Without a season it has nothing.
fn state(world: &mut World, id: CreatureId) -> WindowAnswer {
    let mut answer = WindowAnswer::new("state");
    let pass = world.battle_pass(id).cloned();
    let Some((pass, time)) = pass.zip(world.pass_time(id)) else {
        return answer;
    };
    let PassTime {
        rules,
        week,
        day_left,
        season_left,
        levels_in,
    } = time;
    let price = world.exchange_price(id);
    let left = rules
        .exchange_prices
        .len()
        .saturating_sub(usize::from(pass.exchanges));
    answer
        .line("season")
        .field(rules.season)
        .field(&rules.name)
        .field(rules.weeks)
        .field(week)
        .field(season_left)
        .field(day_left);
    answer
        .line("road")
        .field(pass.points)
        .field(rules.level_at(pass.points))
        .field(rules.levels)
        .field(rules.level_points)
        .flag(pass.premium);
    answer
        .line("exchange")
        .field(left)
        .field(price.unwrap_or(0));
    answer.line("purse").field(pass.purse(&rules));
    if let Some((number, name)) = world.service_offer(Service::BattlePass) {
        answer.line("offer").field(number).field(name);
    }
    let levels = world.service_offer(Service::BattlePassLevel);
    if let Some(((number, name), left)) = levels.zip(levels_in) {
        let line = answer.line("levels").field(number).field(name);
        line.field(left);
    }
    for rank in RANKS {
        let more = match rank {
            Rank::Daily => rules.premium_daily,
            _ => 0,
        };
        let of_rank = rules.of(rank);
        let line = answer.line("rank").field(rank.name());
        line.field(of_rank.points).field(of_rank.count).field(more);
    }
    write_missions(&mut answer, world, &rules, &pass);
    let taken = rules.prizes.iter();
    let taken = taken.filter(|it| pass.has_taken(it.level, it.track));
    for prize in taken {
        let is_premium = prize.track == Track::Premium;
        answer.line("taken").field(prize.level).flag(is_premium);
    }
    for past in &pass.past {
        let rules = world.passes.season(past.season);
        answer
            .line("past")
            .field(past.season)
            .field(rules.map_or("", |it| &it.name))
            .field(past.level)
            .field(rules.map_or(0, |it| it.levels))
            .field(past.points)
            .flag(past.premium);
    }
    answer
}

fn write_missions(answer: &mut WindowAnswer, world: &World, rules: &PassRules, pass: &BattlePass) {
    for mission in &pass.missions {
        let kind = rules.mission(&mission.key);
        let (goal, target) = kind.map_or(("", String::new()), told);
        // The first of the creatures shows what it is about.
        let look = kind.and_then(|kind| match &kind.goal {
            Goal::Kill(Prey::Named(names)) => world.monster_kind(names.first()?),
            _ => None,
        });
        let look = look.map(|it| it.outfit).unwrap_or_default();
        answer
            .line("mission")
            .field(mission.week)
            .field(&mission.key)
            .field(mission.rank.name())
            .field(kind.map_or(&*mission.key, |it| &it.name))
            .field(goal)
            .field(target)
            .field(mission.current)
            // One that the rules no longer have was finished.
            .field(kind.map_or(mission.current, |it| it.amount))
            .flag(mission.done)
            .field(look.look);
        for color in look.colors {
            answer.field(color);
        }
        answer.field(look.addons);
    }
}

/// What a mission asks for, and of whom.
fn told(kind: &MissionKind) -> (&'static str, String) {
    match &kind.goal {
        Goal::Kill(Prey::Any) => ("kill", String::new()),
        Goal::Kill(Prey::Influenced) => ("influenced", String::new()),
        Goal::Kill(Prey::Class(class)) => ("class", class.to_string()),
        Goal::Kill(Prey::Named(names)) => ("creatures", names.join(", ")),
        Goal::KillBoss => ("boss", String::new()),
        Goal::FinishBounty => ("bounty", String::new()),
        Goal::FinishWeeklyTask => ("weekly", String::new()),
        Goal::Train => ("train", String::new()),
    }
}

/// What is in each chest, for this player.
fn prizes(world: &World, id: CreatureId) -> Option<WindowAnswer> {
    let rules = world.pass_time(id)?.rules;
    let mut answer = WindowAnswer::new("prizes");
    for prize in &rules.prizes {
        let is_premium = prize.track == Track::Premium;
        answer.line("prize").field(prize.level).flag(is_premium);
        write_gift(&mut answer, world, id, &prize.gift);
    }
    Some(answer)
}

/// What the shop of the season has, for this player.
fn shop(world: &World, id: CreatureId) -> Option<WindowAnswer> {
    let rules = world.pass_time(id)?.rules;
    let mut answer = WindowAnswer::new("shop");
    for ware in &rules.shop {
        let line = answer.line("ware").field(ware.price);
        line.field(ware.from_season.unwrap_or(0));
        write_gift(&mut answer, world, id, &ware.gift);
    }
    Some(answer)
}

/// Goes on in a line with what something is.
fn write_gift(answer: &mut WindowAnswer, world: &World, id: CreatureId, gift: &Gift) {
    let (view, is_owned) = world.view_gift(id, gift);
    let (kind, thing, amount, more, name) = match view {
        PrizeView::Item {
            type_id,
            count,
            charges,
        } => (
            "item",
            type_id,
            count,
            charges,
            world.item_types().name(type_id),
        ),
        PrizeView::Outfit { look, addons, name } => ("outfit", look, 1, addons.into(), name),
        PrizeView::Mount { look, name } => ("mount", look, 1, 0, name),
        PrizeView::PreyWildcards(count) => ("wildcards", 0, count, 0, ""),
        PrizeView::XpBoost(minutes) => ("boost", 0, minutes, 0, ""),
        PrizeView::Unknown => ("", 0, 0, 0, ""),
    };
    answer
        .field(kind)
        .field(thing)
        .field(amount)
        .field(more)
        .field(name)
        .flag(is_owned);
}
