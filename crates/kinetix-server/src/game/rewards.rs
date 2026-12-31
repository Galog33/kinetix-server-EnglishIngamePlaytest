// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The wall of daily rewards, as the client shows it.

use kinetix_data::rewards::RewardKind;
use kinetix_game::{CreatureId, RewardNews, StreakState, World};
use kinetix_protocol::{self as protocol, RewardBundle, RewardStreak};

use super::session::Session;

fn short(number: u32) -> u16 {
    u16::try_from(number).unwrap_or(u16::MAX)
}

pub fn write_news(session: &mut Session, world: &World, id: CreatureId, news: RewardNews) {
    let Some(wall) = world.reward_wall(id) else {
        return;
    };
    match news {
        RewardNews::Wall { at_shrine } => {
            let days = world.rewards.days.iter().map(|reward| {
                reward.amount.map(|amount| match reward.kind {
                    RewardKind::CosmeticTokens => RewardBundle::CosmeticTokens(amount),
                    RewardKind::PreyWildcards => RewardBundle::PreyWildcards(amount),
                    RewardKind::Item(item) => {
                        RewardBundle::Item(item, world.item_types().name(item), amount)
                    }
                    RewardKind::Experience { minutes } => {
                        RewardBundle::Experience(minutes.into(), amount.into())
                    }
                })
            });
            let days: Vec<_> = days.collect();
            let streak = short(wall.streak);
            let next_day = u32::try_from(wall.next_day).unwrap_or(u32::MAX);
            let state = match wall.state {
                StreakState::Taken => None,
                StreakState::Runs(jokers) => Some(RewardStreak::Runs(short(jokers))),
                StreakState::Lost(jokers) => Some(RewardStreak::Lost(short(jokers))),
                StreakState::New => Some(RewardStreak::New),
            };
            session.write(|writer| {
                protocol::reward_balance(writer, wall.jokers, wall.tokens);
                protocol::cosmetic_tokens(writer, wall.cosmetic_tokens);
                protocol::reward_days(writer, &days, &world.rewards.double_mastery, streak);
                protocol::reward_wall(writer, at_shrine, wall.day, state, next_day, streak);
            });
        }
        RewardNews::Today => session.write(|writer| {
            protocol::cosmetic_tokens(writer, wall.cosmetic_tokens);
            protocol::reward_today(writer, wall.is_taken);
        }),
        RewardNews::History => {
            let taken = world.reward_history(id);
            let taken = taken.iter();
            let taken: Vec<_> = taken
                .map(|it| (it.at, &*it.text, short(it.streak)))
                .collect();
            session.write(|writer| protocol::reward_history(writer, &taken));
        }
        RewardNews::Refused(text) => session.write(|writer| {
            protocol::outcome(writer, protocol::Outcome::Refused, text);
        }),
    }
}
