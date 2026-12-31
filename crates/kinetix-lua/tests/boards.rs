// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The windows of Canary that only scripts answer: daily reward, calendar
//! and task board. Needs its folder, as `datapack.rs` does.
#![allow(clippy::unwrap_used, clippy::indexing_slicing, clippy::panic)]

mod common;

use std::fs;

use common::Game;
use kinetix_core::{Data, Position};
use kinetix_data::{
    calendar::CalendarRules,
    items::ItemTypes,
    map::BaseMap,
    otbm::{RawItem, RawTile},
    rewards::RewardRules,
    tasks::TaskRules,
};
use kinetix_game::{GameEvent, Player, RewardNews, TaskOrder, World};
use kinetix_lua::Folders;

/// Who asks, for the pieces of script of these tests.
const ME: &str = "local me = Game.getPlayers()[1] ";

fn start() -> Game {
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let tiles: Vec<_> = (0..400)
        .map(|n| RawTile {
            position: Position::new(100 + n % 20, 100 + n / 20, 7),
            items: vec![RawItem {
                type_id: 4526,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    let rewards = fs::read_to_string(content.join("systems/daily-reward/daily-reward.toml"));
    world.rewards = RewardRules::read(&rewards.unwrap()).unwrap().into();
    let mut game = Game::new(world, Position::new(105, 105, 7));
    let folders = Folders {
        own: common::own_scripts(),
        ported: Some(content),
    };
    game.engine.load(&folders).unwrap();
    // The calendar runs once a year: here today is its second day.
    {
        let mut world = game.world.borrow_mut();
        let path = "systems/anniversary-calendar/anniversary-calendar.toml";
        let calendar = fs::read_to_string(common::content().join(path)).unwrap();
        world.calendar = CalendarRules::read(&calendar).unwrap().into();
        let today = world.calendar.first.plus(1).at(12, 0, 0).unix();
        world.set_epoch(today);
    }
    game.engine.startup(game.now);
    game.world.borrow_mut().equip(game.player, Vec::new());
    game.run("assert(world.players()[1]:give(2854))");
    game.change(|player| {
        player.vocation = 4;
        player.level = 200;
        player.experience = kinetix_game::experience_for_level(200);
        player.premium_until = u32::MAX;
        player.stamina_minutes = 2_520;
    });
    assert!(game.engine.login(game.player, game.now));
    game.wait(3_000);
    game.events();
    game
}

impl Game {
    fn change(&self, change: impl FnOnce(&mut Player)) {
        let mut world = self.world.borrow_mut();
        let player = world.creature_mut(self.player).unwrap();
        change(player.player_mut().unwrap());
    }

    /// Runs a piece written as the scripts of Canary are.
    fn old(&self, source: &str) {
        self.engine.run_old("test", source).unwrap();
    }

    fn player<T>(&self, look: impl FnOnce(&Player) -> T) -> T {
        let world = self.world.borrow();
        look(world.creature(self.player).unwrap().player().unwrap())
    }

    fn kept(&self, name: &str) -> Option<Data> {
        self.player(|player| player.data.get(name).cloned())
    }

    fn number(&self, name: &str) -> i64 {
        match self.kept(name) {
            Some(Data::Whole(number)) => number,
            other => panic!("{name} is {other:?}"),
        }
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn scripts_open_the_daily_reward_and_hear_of_it() {
    let game = start();
    let streak = |game: &Game| {
        let world = game.world.borrow();
        world.reward_wall(game.player).unwrap().streak
    };
    game.run(
        "on.daily_reward(function(player, day, streak)
            player:set_data('test.told', day * 10 + streak)
        end)
        local me = world.players()[1]
        me:open('daily reward', me:position())",
    );
    let news = |game: &Game| {
        let events = game.events().into_iter();
        let news = events.filter_map(|event| match event {
            GameEvent::RewardNews { news, .. } => Some(news),
            _ => None,
        });
        news.collect::<Vec<_>>()
    };
    assert!(news(&game).contains(&RewardNews::Wall { at_shrine: true }));
    game.world.borrow_mut().take_reward(game.player);
    game.engine.settle(game.now);
    assert_eq!(streak(&game), 1);
    assert_eq!(game.number("test.told"), 11);
    // A script renews the day only once its time has come.
    game.run("world.renew_daily_rewards()");
    game.world.borrow_mut().take_reward(game.player);
    assert_eq!(streak(&game), 1);
}

#[test]
#[ignore = "needs the content and the map"]
fn scripts_open_the_calendar_and_give_its_mounts() {
    let game = start();
    game.run(
        "local me = world.players()[1]
        assert(world.calendar_is_on())
        me:open('calendar')
        local mounts = world.calendar_mounts()
        assert(mounts.claims == 30 and mounts['until'] - mounts.from == 8 * 86400)
        assert(mounts.kinds[1].name == 'horse' and #mounts.kinds[1].colors == 5)
        local state, claims = me:calendar_mount()
        assert(state == 'claims' and claims == 0)
        assert(not me:choose_calendar_mount('horse', 'red'))",
    );
    game.old(&format!(
        "{ME} assert(Game.isCalendarOpen() and me:getCalendarMount() == 'claims')"
    ));
    let events = game.events();
    let shown = |event: &GameEvent| matches!(event, GameEvent::CalendarShown { .. });
    assert!(events.iter().any(shown));
}

#[test]
#[ignore = "needs the content and the map"]
fn tasks_mark_their_monsters_and_count_them() {
    let mut game = start();
    let folder = common::content().join("systems/task-board");
    let read = |name: &str| fs::read_to_string(folder.join(name)).map_err(|it| it.to_string());
    let rules = TaskRules::read(read).unwrap();
    {
        let mut world = game.world.borrow_mut();
        // A task may ask for two hundred shields, which nobody can carry.
        let asked: Vec<_> = rules.deliveries.iter().map(|it| it.item).collect();
        let mut left = asked.clone();
        left.retain(|&item| !world.add_stashed(game.player, item, 1));
        assert_eq!(left, [0; 0], "the stash does not take these");
        for item in asked {
            assert!(world.take_stashed(game.player, item, 1));
        }
        world.task_rules = rules.into();
        // The outfits and mounts of the shop are not loaded here.
        let mut problems = world.check_task_rules();
        problems.retain(|it| it.starts_with("deliveries"));
        assert_eq!(problems, [""; 0]);
        let elite = TaskOrder::ChooseBounty {
            difficulty: 0,
            elite: true,
        };
        world.order_task(game.player, elite);
        world.order_task(game.player, TaskOrder::Select(0));
    }
    let race = game.player(|it| it.tasks.bounty[0].race);
    game.old(&format!(
        "{ME} local at = me:getPosition()
        local kind = MonsterType({race})
        assert(Game.createMonster(kind:getName(), Position(at.x + 2, at.y, at.z), true, true))"
    ));
    game.engine.settle(game.now);
    let monster = {
        let world = game.world.borrow();
        let near = world.creatures_around(Position::new(105, 105, 7), 9, 7..=7);
        near.into_iter()
            .find(|&id| world.creature(id).is_some_and(|it| it.monster().is_some()))
            .unwrap()
    };
    let number = game.world.borrow().creature(monster).unwrap().number();
    let icons = |game: &Game| {
        let world = game.world.borrow();
        let seen = world.icons_seen(game.player, monster);
        let own = world.creature(monster).unwrap().icons().count();
        (seen.iter().map(|it| it.icon).collect::<Vec<_>>(), own)
    };
    assert_eq!(icons(&game), (vec![9], 0));
    // A blow no monster stands.
    game.old(&format!(
        "{ME} for _, kind in ipairs({{ COMBAT_PHYSICALDAMAGE, COMBAT_FIREDAMAGE, COMBAT_ICEDAMAGE }}) do
            doTargetCombatHealth(me, Creature({number}), kind, -9000000, -9000000)
        end"
    ));
    game.engine.settle(game.now);
    game.wait(100);
    let left = game
        .world
        .borrow()
        .creature(monster)
        .map_or(0, |it| it.health());
    assert_eq!(left, 0);
    assert_eq!(game.player(|it| it.tasks.bounty[0].current), 1);
    game.run(
        "local me = world.players()[1]
        me:give_points('soulseals', 5)
        me:give_points('task', 7)
        assert(me:take_points('soulseals', 2) and not me:take_points('soulseals', 4))
        assert(me:points('soulseals') == 3 and me:points('task') == 7 and me:points('elite') == 0)
        assert(not pcall(me.give_points, me, 'gold', 1) and not pcall(me.give_points, me, 'task', -1))
        me:expand_tasks()",
    );
    assert!(game.player(|it| it.tasks.expansion));
}

#[test]
#[ignore = "needs the content"]
fn the_server_save_opens_the_boss_of_the_day_to_all() {
    const DAY: u64 = 24 * 60 * 60 * 1000;
    let mut game = start();
    game.world.borrow_mut().set_epoch(1_798_000_000);
    game.world.borrow_mut().choose_boosted();
    let today = game.world.borrow().boosted();
    assert_ne!(today.boss, 0);
    let wait = |race: u16| -> Box<str> { format!("boss.cooldown.{race}").into() };
    let tire = |game: &Game, races: &[u16]| {
        game.change(|player| {
            player.boss_places.removals = 2;
            for &race in races {
                player.data.set(&wait(race), Some(Data::Whole(1 << 40)));
            }
        });
    };
    let state = |game: &Game, race: u16| {
        game.player(|it| (it.boss_places.removals, it.data.get(&wait(race)).is_some()))
    };
    let other = today.boss + 1;
    tire(&game, &[today.boss, other]);

    // Who was away at the save finds it done on coming in, and only once.
    assert!(game.engine.login(game.player, game.now));
    assert_eq!(state(&game, today.boss), (0, false));
    assert_eq!(state(&game, other), (0, true), "the others still wait");
    tire(&game, &[today.boss]);
    assert!(game.engine.login(game.player, game.now));
    assert_eq!(state(&game, today.boss), (2, true));

    // Who is in the game sees it happen.
    let all: Vec<_> = game.world.borrow().bosses().map(|it| it.race).collect();
    tire(&game, &all);
    game.now += DAY;
    game.world.borrow_mut().set_time(game.now);
    game.engine.run_timers(game.now);
    let next = game.world.borrow().boosted();
    assert_eq!(next.day, today.day + 1);
    assert_eq!(state(&game, next.boss), (0, false));
}
