// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the window about guilds shows. Each line begins with what it is about
//! or, in a list, is one entry of it.

use std::{cmp::Reverse, collections::HashMap};

use kinetix_core::{
    GuildEvent, GuildNews, GuildPerson, GuildRecord, LEADER, PastWar, VICE_LEADER, WarOffer,
    WarTerms,
};
use kinetix_data::guilds::GuildRules;
use kinetix_game::{Creature, CreatureId, World, level_for_experience};
use kinetix_protocol::{MemberOrder, WindowAnswer};

/// Lines on a page of any list.
pub const PAGE: u8 = 50;
/// Events are longer than what is on any other list, and a message has room
/// for so much.
const EVENT_PAGE: u8 = 20;
/// Invitations of one character and vice leaders that are shown. More are
/// there only if someone wants to flood the window.
const MOST_SHOWN: usize = 100;

/// The entries on a page, with the page itself, how many pages there are and
/// how many entries. A page that is not there any more is the last one.
fn paged<T>(all: Vec<T>, page: u32) -> (Vec<T>, [usize; 3]) {
    paged_by(PAGE, all, page)
}

fn paged_by<T>(size: u8, all: Vec<T>, page: u32) -> (Vec<T>, [usize; 3]) {
    let size = usize::from(size);
    let total = all.len();
    let pages = total.div_ceil(size).max(1);
    let page = usize::try_from(page).unwrap_or(usize::MAX).min(pages - 1);
    let some = all.into_iter().skip(page * size).take(size).collect();
    (some, [page, pages, total])
}

fn head(answer: &mut WindowAnswer, places: [usize; 3]) {
    for place in places {
        answer.field(place);
    }
}

fn contains(name: &str, search: &str) -> bool {
    let (name, search) = (name.to_lowercase(), search.trim().to_lowercase());
    name.contains(&search)
}

/// What the owner of the server decided, which the window tells before anyone
/// tries. Without rules guilds are not for this window.
pub fn rules(rules: Option<&GuildRules>) -> WindowAnswer {
    let mut answer = WindowAnswer::new("rules");
    let Some(rules) = rules.filter(|rules| rules.enabled) else {
        answer.line("enabled").field(0);
        return answer;
    };
    let war = &rules.war;
    for (name, value) in [
        ("enabled", 1),
        ("applications", rules.applications.into()),
        ("wars", rules.wars.into()),
        ("level", rules.minimum_level.into()),
        ("cost", rules.cost),
        ("premium", rules.premium.into()),
        ("one-office", rules.one_office_per_account.into()),
        ("vice-leaders", rules.vice_leaders.into()),
        ("days-to-form", rules.days_to_form.into()),
        ("days-to-recover", rules.days_to_recover.into()),
        ("maximum-members", rules.maximum_members.into()),
        ("application-days", rules.application_days.into()),
        ("maximum-wars", war.maximum.into()),
        ("minimum-days", war.minimum_days.into()),
        ("maximum-days", war.maximum_days.into()),
        ("minimum-kills", war.minimum_kills.into()),
        ("maximum-kills", war.maximum_kills.into()),
        ("maximum-fee", war.maximum_fee),
        ("war-cost", war.cost),
        ("answer-days", war.answer_days.into()),
        ("promotion", rules.automatic_promotion.into()),
        ("events", rules.events.into()),
        ("maximum-events", rules.event.maximum.into()),
        ("event-days", rules.event.days_ahead.into()),
    ] {
        answer.line(name).field(value);
    }
    answer
}

/// What waits for an answer of a player: invitations and, if it answers for a
/// guild, applications and declarations of war.
pub fn waiting(world: &World, id: CreatureId) -> [usize; 3] {
    let character = world.creature(id).and_then(Creature::player);
    let Some(character) = character.map(|player| player.character) else {
        return [0; 3];
    };
    let Some(guild) = world.guild_of(id) else {
        return [world.invitations_of(character).count(), 0, 0];
    };
    if !world.is_officer(id) {
        return [0; 3];
    }
    let applicants = guild.applicants.values();
    let leads = guild.level_of(character) == Some(LEADER);
    let offers = world.war_offers_of(guild.id);
    let offers = offers.filter(|offer| leads && !offer.is_accepted && offer.turn == guild.id);
    [
        0,
        applicants.filter(|it| it.refused_at == 0).count(),
        offers.count(),
    ]
}

pub fn notice(waiting: [usize; 3]) -> WindowAnswer {
    let mut answer = WindowAnswer::new("notice");
    head(&mut answer, waiting);
    answer
}

/// How many members of each guild the player may see in the world.
fn present(world: &World, viewer: CreatureId) -> HashMap<u32, usize> {
    let mut present = HashMap::new();
    for (id, _) in world.players() {
        let guild = world.guild_number(id);
        if let Some(guild) = guild.filter(|_| !world.hides_from(id, viewer)) {
            *present.entry(guild).or_default() += 1;
        }
    }
    present
}

fn present_in(world: &World, viewer: CreatureId, guild: u32) -> usize {
    let members = world.guild_members(guild);
    members.filter(|&it| !world.hides_from(it, viewer)).count()
}

/// The page of a guild, which everyone may read.
fn write_page(answer: &mut WindowAnswer, world: &World, viewer: CreatureId, guild: &GuildRecord) {
    let line = answer.line("guild");
    line.field(guild.id).field(&guild.name).field(guild.emblem);
    line.field(guild.founded_at);
    line.flag(guild.is_active).field(guild.ends_at);
    line.flag(guild.takes_applications);
    line.field(guild.members.len());
    line.field(present_in(world, viewer, guild.id));
    let leader = guild.members_of(LEADER).next();
    let leader = leader.map_or("", |(_, member)| &member.who.name);
    answer.line("leader").field(leader);
    answer.line("description").field(&guild.description);
    let mut houses = world.houses();
    if let Some(hall) = houses.find(|house| house.record().guild == guild.id) {
        answer.line("hall").field(&hall.plan.name);
    }
}

pub fn page(world: &World, viewer: CreatureId, guild: &GuildRecord) -> WindowAnswer {
    let mut answer = WindowAnswer::new("page");
    write_page(&mut answer, world, viewer, guild);
    answer
}

/// Where a player stands: its guild, or those it may come to.
pub fn own(world: &World, id: CreatureId) -> Option<WindowAnswer> {
    let creature = world.creature(id)?;
    let player = creature.player()?;
    let mut answer = WindowAnswer::new("own");
    answer.line("now").field(world.unix_time());
    let me = answer.line("me").field(player.character);
    me.field(&creature.name).flag(world.is_premium(id));
    me.field(player.level).field(world.bank(id));
    let Some(guild) = world.guild_of(id) else {
        for (guild, invitation) in world.invitations_of(player.character).take(MOST_SHOWN) {
            let line = answer.line("invitation").field(guild.id);
            line.field(&guild.name).field(guild.emblem);
            line.field(invitation.at);
        }
        for (guild, application) in world.applications_of(player.character) {
            let line = answer.line("application").field(guild.id);
            line.field(&guild.name).field(guild.emblem);
            line.field(application.at).field(application.refused_at);
            line.field(&application.message);
        }
        return Some(answer);
    };
    write_page(&mut answer, world, id, guild);
    answer.line("motto").field(&guild.motto);
    answer.line("bank").field(guild.bank);
    let is_electing = world.is_electing(guild);
    let state = answer.line("state").flag(is_electing);
    state.flag(world.is_closed_by_war(guild.id));
    state.field(world.standing_officers(guild));
    if let Some(seat) = guild.members.get(&player.character) {
        let level = guild.level_of(player.character).unwrap_or(0);
        let line = answer.line("seat").field(seat.rank).field(level);
        line.field(&seat.nick).field(seat.joined_at);
        line.field(guild.votes.get(&player.character).unwrap_or(&0));
    }
    let mut held = HashMap::<u32, usize>::new();
    for member in guild.members.values() {
        *held.entry(member.rank).or_default() += 1;
    }
    for rank in &guild.ranks {
        let line = answer.line("rank").field(rank.id).field(rank.level);
        line.field(held.get(&rank.id).unwrap_or(&0));
        line.field(&rank.name);
        line.field(rank.goal.map_or(0, |goal| goal.kind as u8));
        line.field(rank.goal.map_or(0, |goal| goal.amount));
    }
    if is_electing {
        for (character, vice) in guild.members_of(VICE_LEADER).take(MOST_SHOWN) {
            answer.line("vice").field(character).field(&vice.who.name);
        }
    }
    let waiting = guild.applicants.values().filter(|it| it.refused_at == 0);
    let line = answer.line("waiting").field(guild.invited.len());
    line.field(waiting.count());
    line.field(world.war_offers_of(guild.id).count());
    line.field(world.wars_of(guild.id).count());
    Some(answer)
}

pub fn list(world: &World, viewer: CreatureId, wanted: (u32, bool, &str)) -> WindowAnswer {
    let (page, is_open, search) = wanted;
    let mut found: Vec<_> = world
        .guilds()
        .filter(|guild| !is_open || guild.takes_applications)
        .filter(|guild| contains(&guild.name, search))
        .collect();
    found.sort_by_cached_key(|guild| guild.name.to_lowercase());
    let (some, places) = paged(found, page);
    let present = present(world, viewer);
    let mut answer = WindowAnswer::new("list");
    head(&mut answer, places);
    for guild in some {
        let line = answer.line(guild.id).field(&guild.name);
        line.field(guild.emblem).field(guild.members.len());
        line.field(present.get(&guild.id).unwrap_or(&0));
        line.flag(guild.is_active).flag(guild.takes_applications);
    }
    answer
}

/// What is shown of a person in any list: name, vocation, level and whether
/// it is in the world.
struct Face {
    person: GuildPerson,
    level: u32,
    is_here: bool,
}

fn face(world: &World, viewer: CreatureId, character: u32, who: &GuildPerson) -> Face {
    let here = world.player_of(character);
    let person = world.person_now(character, who);
    Face {
        level: level_for_experience(person.experience),
        person,
        is_here: here.is_some_and(|id| !world.hides_from(id, viewer)),
    }
}

impl Face {
    fn write(&self, line: &mut WindowAnswer) {
        line.field(&self.person.name);
        line.field(self.person.vocation).field(self.level);
        line.flag(self.is_here);
    }
}

pub fn members(
    world: &World,
    viewer: CreatureId,
    guild: &GuildRecord,
    wanted: (u32, MemberOrder, &str),
) -> WindowAnswer {
    let (page, order, search) = wanted;
    let mut found: Vec<_> = guild
        .members
        .iter()
        .filter(|(_, member)| contains(&member.who.name, search))
        .map(|(&it, member)| {
            let place = guild.place_of(member.rank).unwrap_or(usize::MAX);
            (it, member, place, face(world, viewer, it, &member.who))
        })
        .collect();
    // Among equals the higher rank comes first, and then the name.
    found.sort_by_cached_key(|(_, _, place, face)| {
        let name = face.person.name.to_lowercase();
        let by = match order {
            MemberOrder::Rank => 0,
            MemberOrder::Name => return (0, Reverse(0), 0, name),
            MemberOrder::Level => return (0, Reverse(face.level), *place, name),
            MemberOrder::Vocation => face.person.vocation,
            MemberOrder::Presence => u8::from(!face.is_here),
        };
        (by, Reverse(0), *place, name)
    });
    let (some, places) = paged(found, page);
    let is_mate = world.guild_number(viewer) == Some(guild.id);
    let mut answer = WindowAnswer::new("members");
    answer.field(guild.id);
    head(&mut answer, places);
    for (character, member, _, face) in some {
        let rank = guild.rank(member.rank);
        let line = answer.line(character);
        face.write(line);
        line.field(member.rank);
        line.field(rank.map_or(0, |rank| rank.level));
        line.field(rank.map_or("", |rank| &rank.name));
        line.field(&member.nick).field(member.joined_at);
        // Only its mates have to know who is about to be missing.
        line.field(if is_mate { member.leaves_at } else { 0 });
        line.flag(is_mate && world.has_premium_time(character, &member.who));
        line.flag(is_mate && member.is_held);
    }
    answer
}

pub fn invitations(
    world: &World,
    viewer: CreatureId,
    guild: &GuildRecord,
    page: u32,
) -> WindowAnswer {
    let mut found: Vec<_> = guild.invited.iter().collect();
    found.sort_by_key(|(_, it)| Reverse(it.at));
    let (some, places) = paged(found, page);
    let mut answer = WindowAnswer::new("invitations");
    head(&mut answer, places);
    for (&character, invitation) in some {
        let line = answer.line(character);
        face(world, viewer, character, &invitation.who).write(line);
        line.field(invitation.at);
    }
    answer
}

pub fn applications(
    world: &World,
    viewer: CreatureId,
    guild: &GuildRecord,
    page: u32,
) -> WindowAnswer {
    let found = guild.applicants.iter();
    let mut found: Vec<_> = found.filter(|(_, it)| it.refused_at == 0).collect();
    found.sort_by_key(|(_, it)| it.at);
    let (some, places) = paged(found, page);
    let mut answer = WindowAnswer::new("applications");
    head(&mut answer, places);
    for (&character, applicant) in some {
        let line = answer.line(character);
        face(world, viewer, character, &applicant.who).write(line);
        line.field(applicant.at).field(&applicant.message);
    }
    answer
}

/// What the own guild announced, or all of them did for everyone.
pub fn events(kind: &str, found: Vec<(&GuildRecord, &GuildEvent)>, page: u32) -> WindowAnswer {
    let (some, places) = paged_by(EVENT_PAGE, found, page);
    let mut answer = WindowAnswer::new(kind);
    head(&mut answer, places);
    for (guild, event) in some {
        let line = answer.line(event.id).field(guild.id);
        line.field(&guild.name).field(guild.emblem);
        line.field(event.starts_at).flag(event.is_public);
        line.field(&event.title).field(&event.by).field(&event.text);
    }
    answer
}

pub fn news(news: &[GuildNews], (page, total): (u32, u32)) -> WindowAnswer {
    let mut answer = WindowAnswer::new("news");
    answer.field(page);
    answer
        .field(total.div_ceil(PAGE.into()).max(1))
        .field(total);
    for it in news {
        let line = answer.line(it.at).field(it.kind as u8);
        line.field(&it.who).field(&it.whom);
        line.field(it.gold).field(&it.detail);
    }
    answer
}

/// Which side of a war a guild is on, and which the other.
fn sides(guilds: [u32; 2], guild: u32) -> Option<(usize, u32)> {
    let [first, second] = guilds;
    match guild {
        _ if guild == first => Some((0, second)),
        _ if guild == second => Some((1, first)),
        _ => None,
    }
}

/// Two numbers with the one of `side` first.
fn turned<T>([first, second]: [T; 2], side: usize) -> [T; 2] {
    match side {
        0 => [first, second],
        _ => [second, first],
    }
}

fn write_offer(line: &mut WindowAnswer, offer: &WarOffer, guild: u32, side: usize) {
    let WarTerms {
        days,
        kill_limit,
        fees,
        comment,
    } = &offer.terms;
    let [own, other] = turned(*fees, side);
    line.field(days).field(kill_limit).field(own).field(other);
    line.field(offer.at).flag(side == 0);
    line.flag(offer.turn == guild).flag(offer.is_accepted);
    line.field(comment);
}

/// The wars of a guild and, for its members, those that did not begin.
pub fn wars(world: &World, viewer: CreatureId, guild: &GuildRecord) -> WindowAnswer {
    let name = |guild: u32| world.guild(guild).map_or("", |guild| &guild.name);
    let mut answer = WindowAnswer::new("wars");
    answer.field(guild.id);
    for war in world.wars_of(guild.id) {
        let Some((side, enemy)) = sides(war.guilds, guild.id) else {
            continue;
        };
        let line = answer.line("war").field(war.id);
        line.field(enemy).field(name(enemy));
        line.field(world.guild(enemy).map_or(0, |guild| guild.emblem));
        for kills in turned(war.kills, side) {
            line.field(kills);
        }
        line.field(war.kill_limit);
        line.field(war.started_at).field(war.ends_at);
        for fee in turned(war.fees, side) {
            line.field(fee);
        }
    }
    if world.guild_number(viewer) != Some(guild.id) {
        return answer;
    }
    for offer in world.war_offers_of(guild.id) {
        if let Some((side, enemy)) = sides(offer.guilds, guild.id) {
            let line = answer.line("offer").field(offer.id);
            line.field(enemy).field(name(enemy));
            line.field(world.guild(enemy).map_or(0, |guild| guild.emblem));
            write_offer(line, offer, guild.id, side);
        }
    }
    answer
}

pub fn past_wars(guild: u32, wars: &[PastWar], (page, total): (u32, u32)) -> WindowAnswer {
    let mut answer = WindowAnswer::new("past-wars");
    answer.field(guild).field(page);
    answer
        .field(total.div_ceil(PAGE.into()).max(1))
        .field(total);
    for war in wars {
        let Some((side, enemy)) = sides(war.guilds, guild) else {
            continue;
        };
        let [_, name] = turned([&war.names[0], &war.names[1]], side);
        let line = answer.line(war.id).field(enemy).field(name);
        for kills in turned(war.kills, side) {
            line.field(kills);
        }
        line.field(war.started_at).field(war.ended_at);
        line.field(war.how as u8);
        // Won, lost or neither.
        line.field(match war.winner {
            Some(winner) if winner == guild => 1,
            Some(_) => 2,
            None => 0,
        });
        line.field(war.prize);
    }
    answer
}
