// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What gems do, on the real map, which needs the content:
//!
//! `cargo test --release -p kinetix-lua --test gems -- --ignored`
#![allow(clippy::unwrap_used, clippy::panic)]

mod common;

use common::Game;
use kinetix_core::Position;
use kinetix_game::UseOn;

const SAPPHIRE: u16 = 675;
const RUBY: u16 = 676;
const EMERALD: u16 = 677;
const AMETHYST: u16 = 678;
const SMALL_RUBY: u16 = 3030;

fn start() -> Game {
    let (game, report) = Game::on_the_real_map();
    let ours = |text: &&String| {
        ["gems", "grinder", "feyrist", "elemental_spheres"]
            .iter()
            .any(|name| text.contains(name))
    };
    let wrong: Vec<_> = report.waiting.iter().filter(ours).collect();
    assert!(wrong.is_empty(), "{wrong:?}");
    game
}

impl Game {
    fn set(&self, quest: &str, value: u32) {
        self.run(&format!("world.players()[1]:set_quest('{quest}', {value})"));
    }

    #[track_caller]
    fn is_at(&self, quest: &str, value: u32) {
        self.run(&format!(
            "local is = world.players()[1]:quest('{quest}') assert(is == {value}, is)"
        ));
    }

    fn has(&self, on: Position, type_id: u16) -> bool {
        self.types_at(on).contains(&type_id)
    }

    /// Uses a gem on a thing, both under the player.
    fn power(&mut self, gem: u16, thing: u16) {
        let here = self.position();
        if !self.has(here, thing) {
            self.lay(thing, 1, here);
        }
        self.work_on(gem, here, thing);
        self.wait(2_000);
    }

    fn use_thing(&mut self, on: Position, type_id: u16) {
        self.use_at(on, type_id, UseOn::Itself { window: 0 });
    }

    /// Lets a long time pass at once.
    fn skip(&mut self, minutes: u64) {
        self.now += minutes * 60_000;
        for _ in 0..1_000 {
            if !self.world.borrow_mut().take_due(self.now) {
                break;
            }
            self.engine.settle(self.now);
        }
    }

    /// Takes away what a test left under the player.
    fn clean(&self, types: &[u16]) {
        for kind in types {
            self.run(&format!(
                "local tile = world.tile(world.players()[1]:position()) \
                 local item = tile:item({kind}) if item then item:remove() end"
            ));
        }
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn gems_put_power_into_things_for_a_while() {
    let mut game = start();
    let here = game.position();
    for (gem, thing, into) in [
        (RUBY, 8077, 8078),
        (SAPPHIRE, 8077, 8079),
        (AMETHYST, 8077, 8080),
        (EMERALD, 8077, 8081),
        (RUBY, 9020, 9019),
        (EMERALD, 9035, 9034),
        (EMERALD, 9040, 9039),
        (SMALL_RUBY, 3229, 3230),
    ] {
        game.power(gem, thing);
        assert!(game.has(here, into), "{gem} on {thing}");
        assert!(!game.has(here, gem) && !game.has(here, thing), "{gem}");
        game.clean(&[into]);
    }
    let told = game.told().join(" ");
    assert!(
        told.contains("Hidden Powers") && told.contains("I Like it Fancy"),
        "{told}"
    );

    // The helmet is also used on the ruby.
    game.lay(SMALL_RUBY, 1, here);
    game.work_on(3229, here, SMALL_RUBY);
    assert!(game.has(here, 3230) && !game.has(here, SMALL_RUBY));
}

#[test]
#[ignore = "needs the content and the map"]
fn the_power_ends_and_can_be_given_again() {
    let mut game = start();
    let here = game.position();
    for (gem, thing, into, minutes) in [
        (SAPPHIRE, 8077, 8079, 15),
        (SMALL_RUBY, 3229, 3230, 30),
        (EMERALD, 9035, 9034, 8 * 24 * 60),
    ] {
        for _ in 0..2 {
            game.power(gem, thing);
            assert!(game.has(here, into), "{thing}");
            game.skip(minutes - 1);
            assert!(game.has(here, into), "{thing} too soon");
            game.skip(2);
            assert!(game.has(here, thing), "{thing} did not end");
        }
        game.clean(&[thing]);
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn weapons_arrows_and_gems_are_not_enchanted() {
    let mut game = start();
    let here = game.position();
    for (gem, thing) in [
        (RUBY, 3271),
        (SAPPHIRE, 3447),
        (SAPPHIRE, 9020),
        (RUBY, 8078),
    ] {
        game.power(gem, thing);
        assert!(
            game.has(here, gem) && game.has(here, thing),
            "{gem} on {thing}"
        );
        game.clean(&[gem, thing]);
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn small_gems_lead_to_feyrist_and_back() {
    let mut game = start();
    let mission = "U11_40.ThreatenedDreams.Mission01.1";
    for (gem, shrine, home) in [
        (3029, (32_194, 31_418, 2), (32_192, 31_419, 2)),
        (3030, (32_910, 32_338, 15), (32_911, 32_336, 15)),
        (3032, (32_973, 32_225, 7), (32_972, 32_227, 7)),
        (3033, (33_060, 32_713, 5), (33_059, 32_716, 5)),
    ] {
        let shrine = Position::new(shrine.0, shrine.1, shrine.2);
        let home = Position::new(home.0, home.1, home.2);
        let altar = *game.types_at(shrine).last().unwrap();
        game.set(mission, 15);
        game.place(home);
        let from = game.free_beside(shrine).unwrap();
        game.place(from);
        game.work_on(gem, shrine, altar);
        game.wait(2_000);
        assert!(game.position() == from && game.has(from, gem), "{gem}");

        // Another gem is not taken either.
        game.set(mission, 16);
        let other = if gem == 3029 { 3030 } else { 3029 };
        game.work_on(other, shrine, altar);
        game.wait(2_000);
        assert!(game.position() == from && game.has(from, other), "{gem}");

        game.work_on(gem, shrine, altar);
        game.wait(2_000);
        assert!(!game.has(from, gem), "{gem}");
        let feyrist = game.position();
        assert!(feyrist.x > 33_400, "{gem} led to {feyrist}");

        // Any shrine there leads back.
        let mut found = None;
        for x in feyrist.x - 8..=feyrist.x + 8 {
            for y in feyrist.y - 8..=feyrist.y + 8 {
                let at = Position::new(x, y, feyrist.z);
                if let Some(&kind) = game
                    .types_at(at)
                    .iter()
                    .find(|kind| (146..162).contains(*kind))
                {
                    found = found.or(Some((at, kind)));
                }
            }
        }
        let (altar_there, kind) = found.expect("no shrine in Feyrist");
        game.stand_beside(altar_there);
        game.use_thing(altar_there, kind);
        assert_eq!(game.position(), home, "{gem}");
        game.wait(2_000);
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn the_machine_of_the_elemental_spheres_takes_twenty() {
    let mut game = start();
    let machine = Position::new(33_268, 31_830, 10);
    let gems = "U8_2.ElementalSpheres.MachineGemCount";
    game.run("world.players()[1]:set_vocation(4)");
    let here = Position::new(33_268, 31_831, 10);
    game.place(here);
    game.lay(AMETHYST, 25, here);
    game.work_on(AMETHYST, machine, 842);
    game.wait(2_000);
    game.is_at(gems, 0); // Arkulius did not ask for it yet

    game.set("U8_2.ElementalSpheres.QuestLine", 1);
    game.work_on(RUBY, machine, 842);
    game.wait(2_000);
    game.is_at(gems, 0);
    assert!(game.has(here, RUBY));

    for _ in 0..22 {
        game.work_on(AMETHYST, machine, 842);
        game.wait(2_000);
    }
    game.is_at(gems, 20);

    game.use_thing(machine, 842);
    assert_eq!(game.position(), Position::new(33_087, 32_096, 13));
    game.is_at(gems, 0);
    game.place(here);
    game.wait(2_000);
    game.work_on(AMETHYST, machine, 846);
    game.is_at(gems, 0);
}
