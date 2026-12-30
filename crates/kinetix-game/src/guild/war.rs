// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Wars between guilds: who is in one, whose deaths count and how it ends.

use std::{
    cmp::{Ordering, Reverse},
    collections::BTreeSet,
};

use kinetix_core::{GuildChange, GuildNewsKind, GuildWar, WarEnd};

use crate::{CreatureId, GameEvent, MessageKind, World};

const DAY: u64 = 24 * 60 * 60;
/// How many deaths of the same enemy count in a day, if nobody says it.
const MOST_OF_ONE: u32 = 5;
/// For how long who is out of a war cannot help who was hurt in it.
const SORE_MS: u64 = 60_000;
/// Most killers a message names.
const MOST_NAMED: usize = 20;

impl World {
    /// The war between two guilds, in any order.
    pub(super) fn war_between(&self, one: u32, other: u32) -> Option<&GuildWar> {
        self.current_wars()
            .find(|war| war.guilds == [one, other] || war.guilds == [other, one])
    }

    pub(super) fn current_wars(&self) -> impl Iterator<Item = &GuildWar> {
        let now = self.unix_time();
        let wars = self.guilds.wars.values();
        wars.filter(move |war| war.ends_at == 0 || war.ends_at > now)
    }

    /// Whether the guilds of two players are at war with each other.
    #[must_use]
    pub fn are_at_war(&self, one: CreatureId, other: CreatureId) -> bool {
        let guild = |id| self.guild_number(id);
        let guilds = guild(one).zip(guild(other));
        guilds.is_some_and(|(one, other)| self.war_between(one, other).is_some())
    }

    /// Whether the guild of a player is at war with any other.
    pub(crate) fn is_in_a_war(&self, id: CreatureId) -> bool {
        let guild = self.guild_number(id);
        guild.is_some_and(|guild| self.current_wars().any(|war| war.guilds.contains(&guild)))
    }

    /// Remembers that an enemy hurt a player or what serves it.
    pub(crate) fn note_war_wound(&mut self, id: CreatureId, by: CreatureId) {
        if self.guilds.wars.is_empty() {
            return;
        }
        let guild = |id| self.guild_number(self.leader(id));
        let guilds = guild(id).zip(guild(by));
        let war = guilds.and_then(|(one, other)| self.war_between(one, other));
        if let Some(war) = war.map(|war| war.id) {
            self.guilds.sore.insert((id, war), self.now);
        }
    }

    /// Whether one may heal or strengthen another. Who is out of a war may
    /// not help who was just hurt in it, says the manual.
    #[must_use]
    pub fn may_help(&self, by: CreatureId, id: CreatureId) -> bool {
        if self.guilds.sore.is_empty() || !self.is_pvp(by, id) {
            return true;
        }
        let helper = self.guild_number(self.leader(by));
        !self.current_wars().any(|war| {
            let hurt = self.guilds.sore.get(&(id, war.id));
            hurt.is_some_and(|at| at + SORE_MS > self.now)
                && helper.is_none_or(|guild| !war.guilds.contains(&guild))
        })
    }

    pub(crate) fn forget_war_wounds(&mut self, id: CreatureId) {
        self.guilds.sore.retain(|key, _| key.0 != id);
    }

    /// Counts the death of a player in the wars of its guild.
    ///
    /// ASSUMED(15.40): it counts if all the players who hurt it were enemies.
    /// The manual does not say; the words of the messages, and this rule, are
    /// from what players copied from the official game in 2012. That mates of
    /// the victim do not matter is ours, or they could spoil every kill.
    pub(crate) fn count_war_death(&mut self, victim: CreatureId, killer: Option<CreatureId>) {
        let Some(losers) = self.guild_number(victim) else {
            return;
        };
        let mut hunters = self.killers(victim, killer);
        hunters.retain(|&(who, _)| !self.are_mates(who, victim));
        hunters.sort_by_key(|&(_, amount)| Reverse(amount));
        let hunters: Vec<_> = hunters.into_iter().map(|(who, _)| who).collect();
        let fair = hunters.iter().all(|&who| self.are_at_war(who, victim));
        let enemies = hunters.iter().filter(|&&who| self.are_at_war(who, victim));
        let guilds: BTreeSet<_> = enemies.filter_map(|&who| self.guild_number(who)).collect();
        for winners in guilds {
            self.score(winners, losers, victim, killer, &hunters, fair);
        }
    }

    fn score(
        &mut self,
        by: u32,
        of: u32,
        victim: CreatureId,
        killer: Option<CreatureId>,
        hunters: &[CreatureId],
        fair: bool,
    ) {
        let name = |id| self.creature(id).map(|creature| &*creature.name);
        // The one who gave the last blow or, if it was not one of them, the one
        // who did most.
        let mine = |who: &CreatureId| self.guild_number(*who) == Some(by);
        let killer = killer.map(|it| self.leader(it)).filter(mine);
        let killer = killer.or_else(|| hunters.iter().copied().find(mine));
        let names: Vec<_> = hunters.iter().filter_map(|&who| name(who)).collect();
        let names = names.get(..MOST_NAMED).unwrap_or(&names).join(" and ");
        let (Some(victim), Some(killer)) = (name(victim), killer.and_then(name)) else {
            return;
        };
        let (victim, killer) = (Box::<str>::from(victim), Box::<str>::from(killer));
        let guild_name = |id| self.guild(id).map(|guild| guild.name.clone());
        let Some((winners, losers)) = guild_name(by).zip(guild_name(of)) else {
            return;
        };
        let most = self.guild_rules.as_ref();
        let most = most.map_or(MOST_OF_ONE, |rules| rules.war.kills_of_same_victim);
        let most = usize::try_from(most).unwrap_or(usize::MAX);
        let at = self.unix_time();
        let war = self.war_between(by, of).map(|war| war.id);
        let Some(war) = war.and_then(|war| self.guilds.wars.get_mut(&war)) else {
            return;
        };
        war.fallen.retain(|&(_, then)| then + DAY > at);
        let deaths = war.fallen.iter().filter(|(name, _)| *name == victim);
        let counts = fair && deaths.take(most).count() < most;
        let [one, other] = &mut war.kills;
        let (ours, theirs) = if war.guilds.first() == Some(&by) {
            (one, other)
        } else {
            (other, one)
        };
        if counts {
            *ours = ours.saturating_add(1);
            war.fallen.push((victim.clone(), at));
        }
        // ASSUMED(15.40): each guild reads its own score first.
        let (ours, theirs) = (*ours, *theirs);
        let (id, limit) = (war.id, war.kill_limit);
        let end = |ours: u32, theirs: u32| match (counts, limit) {
            (false, _) => "The kill doesn't count.".to_owned(),
            (true, 0) => format!("The new score is {ours}:{theirs} frags."),
            (true, _) => format!("The new score is {ours}:{theirs} frags (limit {limit})."),
        };
        let to_winners = format!(
            "Opponent {victim} of the {losers} was killed by {names}. {}",
            end(ours, theirs)
        );
        let to_losers = format!(
            "Guild member {victim} was killed by {names} of the {winners}. {}",
            end(theirs, ours)
        );
        if counts {
            self.guilds.changes.push(GuildChange::Kill {
                war: id,
                by,
                killer,
                victim,
                at,
            });
        }
        self.tell_guild(by, &to_winners);
        self.tell_guild(of, &to_losers);
        if counts && limit > 0 && ours >= limit {
            self.end_war(id, at, WarEnd::Kills, None);
        }
    }

    pub(super) fn tell_guild(&mut self, guild: u32, text: &str) {
        for member in self.guild_members(guild).collect::<Vec<_>>() {
            self.tell(member, MessageKind::Guild, text);
        }
    }

    /// Ends the wars whose time is over, and forgets old wounds.
    pub(crate) fn review_wars(&mut self) {
        let (now, unix) = (self.now, self.unix_time());
        self.guilds.sore.retain(|_, at| *at + SORE_MS > now);
        let wars = self.guilds.wars.values();
        let late = wars.filter(|war| war.ends_at != 0 && war.ends_at <= unix);
        for (war, at) in late.map(|war| (war.id, war.ends_at)).collect::<Vec<_>>() {
            self.end_war(war, at, WarEnd::Time, None);
        }
    }

    /// Whoever killed more wins, be it for the limit or for the time, unless
    /// one of them gives up or is over.
    pub(super) fn end_war(&mut self, war: u32, at: u64, how: WarEnd, loser: Option<u32>) {
        let Some(over) = self.guilds.wars.remove(&war) else {
            return;
        };
        let [first, second] = over.guilds;
        let [kills, other_kills] = over.kills;
        let [one, other] = over.guilds.map(|guild| self.guild_called(guild));
        let order = match loser {
            Some(loser) if loser == first => Ordering::Less,
            Some(_) => Ordering::Greater,
            None => kills.cmp(&other_kills),
        };
        // ASSUMED(15.40): the manual says that the end and who won are told
        // in the channels of both guilds, not with which words.
        let (text, winner) = match order {
            Ordering::Greater => {
                let text = format!("{one} has won the war against {other}.");
                (text, Some(first))
            }
            Ordering::Less => {
                let text = format!("{other} has won the war against {one}.");
                (text, Some(second))
            }
            Ordering::Equal => {
                let text = format!("The war between {one} and {other} has ended in a draw.");
                (text, None)
            }
        };
        let (gold, prize) = spoils(&over, how, order);
        self.guilds.changes.push(GuildChange::WarOver {
            war,
            at,
            winner,
            how,
            prize,
        });
        for ((guild, about), gold) in [(first, &other), (second, &one)].into_iter().zip(gold) {
            if gold > 0
                && let Some(bank) = self.guild(guild).map(|it| it.bank)
            {
                self.set_guild_bank(guild, bank.saturating_add(gold));
            }
            let kind = match winner {
                None => GuildNewsKind::WarDrawn,
                Some(winner) if winner == guild => GuildNewsKind::WarWon,
                Some(_) => GuildNewsKind::WarLost,
            };
            self.note_news(guild, kind, "", about, gold, "");
        }
        for guild in over.guilds {
            self.tell_guild(guild, &text);
            self.emit(GameEvent::EmblemsChanged { guild });
        }
    }
}

/// The gold that each guild gets when a war ends, and how much of it was of
/// the one that lost.
///
/// Who reached the limit, or whose enemy gave up, gets all. If only the time
/// is over, the part of the fee of the other is that of the kills it had
/// more: with 12 against 4, two thirds (manual, 5.8.4).
fn spoils(war: &GuildWar, how: WarEnd, order: Ordering) -> ([u64; 2], u64) {
    let [one, other] = war.fees;
    let [kills, other_kills] = war.kills;
    let lost = |fee: u64, most: u32, least: u32| {
        if how != WarEnd::Time || most == 0 {
            return fee;
        }
        let part = u128::from(fee) * u128::from(most.saturating_sub(least)) / u128::from(most);
        u64::try_from(part).unwrap_or(fee)
    };
    match order {
        Ordering::Equal => ([one, other], 0),
        Ordering::Greater => {
            let prize = lost(other, kills, other_kills);
            ([one.saturating_add(prize), other - prize], prize)
        }
        Ordering::Less => {
            let prize = lost(one, other_kills, kills);
            ([one - prize, other.saturating_add(prize)], prize)
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_fees_go_to_who_won_as_the_manual_says() {
        let war = |kills| GuildWar {
            kills,
            fees: [1000, 600],
            ..GuildWar::default()
        };
        let split = |kills, how, order| spoils(&war(kills), how, order);
        use Ordering::{Equal, Greater, Less};
        assert_eq!(split([12, 4], WarEnd::Time, Greater), ([1400, 200], 400));
        assert_eq!(split([4, 12], WarEnd::Time, Less), ([334, 1266], 666));
        assert_eq!(split([5, 0], WarEnd::Time, Greater), ([1600, 0], 600));
        assert_eq!(split([5, 5], WarEnd::Time, Equal), ([1000, 600], 0));
        assert_eq!(split([12, 4], WarEnd::Kills, Greater), ([1600, 0], 600));
        // Who gives up loses even with more kills.
        assert_eq!(split([12, 4], WarEnd::Surrender, Less), ([0, 1600], 1000));
        assert_eq!(split([0, 0], WarEnd::Disbanded, Greater), ([1600, 0], 600));
    }
}
