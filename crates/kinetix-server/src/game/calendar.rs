// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Anniversary Calendar, as the client shows it.

use kinetix_data::calendar::{Gift, GiftKind};
use kinetix_game::{CreatureId, DayState, MountState, World};
use kinetix_protocol::{self as protocol, CalendarGift, ShownDay, ShownGift, ShownState};

use super::session::Session;

fn shown(kind: GiftKind) -> (CalendarGift, &'static str) {
    match kind {
        GiftKind::BountyPoints => (CalendarGift::BountyPoints, "Bounty Points"),
        GiftKind::CosmeticTokens => (CalendarGift::CosmeticTokens, "Cosmetic Reward Tokens"),
        GiftKind::PreyWildcards => (CalendarGift::PreyWildcards, "Prey Wildcards"),
        GiftKind::HuntingPoints => (CalendarGift::HuntingPoints, "Hunting Task Points"),
        GiftKind::Presents => (CalendarGift::Presents, "Presents from Santa Claus"),
        GiftKind::Loot => (CalendarGift::Loot, "Bonus Loot"),
        GiftKind::BountyExperience => (CalendarGift::BountyExperience, "Bounty Task XP"),
        GiftKind::WeaponExperience => (CalendarGift::WeaponExperience, "Weapon Proficiency XP"),
        GiftKind::Bestiary => (CalendarGift::Bestiary, "Extra Bestiary Progress Chance"),
        GiftKind::Onslaught => (CalendarGift::Onslaught, "Onslaught"),
        GiftKind::Ruse => (CalendarGift::Ruse, "Ruse"),
        GiftKind::Momentum => (CalendarGift::Momentum, "Momentum"),
        GiftKind::Transcendence => (CalendarGift::Transcendence, "Transcendence"),
        GiftKind::Amplification => (CalendarGift::Amplification, "Amplification"),
    }
}

/// The last of the ones that last says for how long all of them do.
fn gifts(gifts: &[Gift], minutes: u16) -> Vec<ShownGift> {
    let time = if minutes.is_multiple_of(60) {
        format!("{}h", minutes / 60)
    } else {
        format!("{minutes}min")
    };
    let last = gifts.iter().rposition(|gift| gift.kind.lasts());
    let gifts = gifts.iter().enumerate().map(|(index, it)| {
        let (gift, name) = shown(it.kind);
        ShownGift {
            gift,
            amount: it.amount,
            is_percent: it.kind.lasts(),
            text: if last == Some(index) {
                format!("{name} for {time}")
            } else {
                name.into()
            },
        }
    });
    gifts.collect()
}

pub fn write(session: &mut Session, world: &World, id: CreatureId) {
    let rules = &world.calendar;
    let mut countdown = true;
    let days = world.calendar_days(id).into_iter().zip(&rules.days);
    let days = days.map(|(day, given)| {
        let (state, seconds) = match day.state {
            DayState::Claimed => (ShownState::Claimed, None),
            DayState::Missed => (ShownState::Missed, None),
            DayState::Available(left) => (ShownState::Available, Some(left)),
            // Only the next one to open counts down.
            DayState::Locked(left) => {
                let is_next = std::mem::take(&mut countdown);
                (ShownState::Locked, is_next.then_some(left))
            }
        };
        ShownDay {
            gifts: gifts(given, rules.favor_minutes),
            state,
            asks: day.replaces,
            is_today: day.is_today,
            seconds,
        }
    });
    let days: Vec<_> = days.collect();
    // ASSUMED(15.40): the hint is for who can choose the mount now.
    let hint = world.calendar_mount(id) == Some(MountState::Ready);
    let experience = world.calendar_experience(id);
    let cards = u8::try_from(kinetix_game::MOST_CARDS).unwrap_or(u8::MAX);
    session.write(|writer| protocol::calendar(writer, hint, experience, cards, &days));
}
