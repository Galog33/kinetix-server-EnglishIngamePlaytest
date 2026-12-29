// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the store and the calendar change in the game.

use kinetix_game::{Act, Attack, Creature, Might, Player, WaitKind};

use crate::object::Who;

use super::Natives;

pub fn add(natives: &Natives<'_>) -> mlua::Result<()> {
    // The boost of the store, its seconds, that of the calendar and whether
    // the time of the first is stopped.
    natives.ask("boosts", |world, who: Who| {
        let player = world.creature(who.0).and_then(Creature::player);
        let boosts = player.map(Player::boosts).unwrap_or_default();
        let (percent, seconds) = boosts.store;
        (percent, seconds, boosts.calendar, boosts.paused)
    })?;
    natives.change(
        "set_store_boost",
        |world, (who, percent, seconds): (Who, Option<u16>, Option<u32>)| {
            world.set_store_boost(who.0, percent, seconds);
        },
    )?;
    // The seconds a concoction still works; zero for one that does not.
    natives.ask("concoction_left", |world, (who, item): (Who, u16)| {
        let mut known = world.concoctions(who.0).into_iter();
        known.find(|it| it.0 == item).map_or(0, |it| it.1)
    })?;
    // Both are only for what the player is shown.
    natives.change(
        "show_concoction",
        |world, (who, item, seconds): (Who, u16, u32)| {
            world.show_concoction(who.0, item, seconds);
        },
    )?;
    natives.change(
        "show_wait",
        |world, (who, name, kind, item, seconds): (Who, String, String, u16, u32)| {
            if let Some(kind) = WaitKind::named(&kind) {
                world.show_wait(who.0, &name, (kind, item), seconds);
            }
        },
    )?;
    natives.change("practise", |world, (who, practises): (Who, bool)| {
        world.practise(who.0, practises);
    })?;
    natives.ask("practises", |world, who: Who| world.practises(who.0))?;
    natives.change(
        "strengthen_potions",
        |world, (percent, bonus): (u16, i16)| {
            world.strengthen_potions(percent, bonus);
        },
    )?;
    natives.change("keep_potions", |world, last: bool| world.keep_potions(last))?;
    natives.change("set_hazard", |world, (who, level): (Who, u16)| {
        world.set_hazard(who.0, level);
    })?;
    natives.ask("hazard", |world, who: Who| world.hazard_of(who.0))?;
    natives.ask("is_hazardous", |world, who: Who| world.is_hazardous(who.0))?;
    natives.ask("hazard_faced", |world, who: Who| world.hazard_faced(who.0))?;
    natives.change("spare_hazard", |world, (who, spared): (Who, bool)| {
        world.spare_hazard(who.0, spared);
    })?;
    souls(natives)
}

/// The soulpit and animus mastery.
fn souls(natives: &Natives<'_>) -> mlua::Result<()> {
    natives.change(
        "embrace",
        |world, (who, stacks, might): (Who, u8, Option<String>)| {
            let might = might.and_then(|might| match &*might {
                "overpower" => Some(Might::Overpower),
                "enrage" => Some(Might::Enrage),
                _ => None,
            });
            world.embrace(who.0, stacks, might)
        },
    )?;
    natives.ask("is_soul", |world, who: Who| world.is_soul(who.0))?;
    // A spell of a script, how often it may come, in milliseconds, and its
    // chance each time, in a hundred.
    natives.change(
        "teach_spell",
        |world, (who, name, every_ms, chance): (Who, String, u32, u8)| {
            let attack = Attack {
                every_ms,
                chance,
                range: 0,
                act: Act::Script {
                    name: name.into(),
                    amount: (0, 0),
                },
            };
            world.teach_attack(who.0, attack)
        },
    )?;
    natives.ask("has_animus", |world, (who, race): (Who, u16)| {
        world.has_animus(who.0, race)
    })?;
    natives.ask("animus_count", |world, who: Who| world.animus_count(who.0))?;
    natives.change("set_animus", |world, (who, race, on): (Who, u16, bool)| {
        world.set_animus(who.0, race, on)
    })?;
    natives.change("master_soul", |world, (who, race): (Who, u16)| {
        world.master_soul(who.0, race);
    })
}
