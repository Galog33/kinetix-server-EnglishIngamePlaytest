// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Tells what copies of the hunts of a map cost, in memory and time.
//!
//! `cargo run --release -p kinetix-lua --example instance_report -- \
//!     <data folder> <map.otbm, with its -zones.xml and -monster.xml> [copies] [area]`

use std::{cell::RefCell, env, error::Error, fs, fs::File, path::PathBuf, rc::Rc, time::Instant};

use kinetix_core::Position;
use kinetix_data::{items::ItemTypes, map::BaseMap, spawns, zones};
use kinetix_game::{Creature, CreatureKind, GameEvent, Player, World};
use kinetix_lua::{Audience, Engine, Folders};

/// Times that copies are opened, before anything is measured.
const FILL: u32 = 10;

struct Nobody;

impl Audience for Nobody {
    fn tell(&self, _: &World, _: Vec<GameEvent>) {}
}

/// Private memory of the process, in KB.
fn memory() -> f64 {
    let stats = memory_stats::memory_stats();
    stats.map_or(0.0, |stats| {
        f64::from(u32::try_from(stats.virtual_mem / 1024).unwrap_or(u32::MAX))
    })
}

fn main() -> Result<(), Box<dyn Error>> {
    let mut args = env::args().skip(1);
    let own = PathBuf::from(args.next().ok_or("the data folder is missing")?);
    let map_file = PathBuf::from(args.next().ok_or("the map is missing")?);
    let copies: u32 = args.next().map_or(Ok(100), |it| it.parse())?;
    let along = |what: &str| {
        let name = map_file.file_stem().unwrap_or_default().to_string_lossy();
        fs::read_to_string(map_file.with_file_name(format!("{name}-{what}.xml")))
    };
    let items = own.join("items");
    let mut types = ItemTypes::from_appearances(&fs::read(items.join("appearances.dat"))?)?;
    types.apply_xml(&fs::read(items.join("items.xml"))?)?;
    let map = BaseMap::load(File::open(&map_file)?, &types)?;
    let world = Rc::new(RefCell::new(World::new(map, types)));
    let engine = Engine::new(Rc::clone(&world), Rc::new(Nobody))?;
    engine.load(&Folders {
        ported: Some(own.clone()),
        own,
    })?;
    let mut world = world.borrow_mut();
    for name in world.chart_instances(zones::read(&along("zones")?)?) {
        println!("{name} has no tiles");
    }
    let (born, unknown) = world.populate(&spawns::read(&along("monster")?)?);
    let before = memory();
    for name in world.settle_instances()? {
        println!("{name} has no way in");
    }
    println!(
        "{:.0} KB for what is common to all copies",
        memory() - before
    );
    world.take_events();
    println!(
        "{born} monsters on the map, {} unknown; {:.0} MB",
        unknown.len(),
        memory() / 1024.0
    );

    println!("room for {} copies at once", world.most_instances());
    if born == 0 {
        return Err("no monster was born, so there is nothing to measure".into());
    }

    // Loading leaves free memory behind that copies would use unseen, so many
    // are opened first and only the last ones are measured.
    let ground: usize = args.next().map_or(Ok(0), |it| it.parse())?;
    let area = world.instance_grounds().get(ground);
    let area = area.ok_or("there is no such area")?;
    let (name, tiles) = (area.zone.name.clone(), area.shape.len());
    let middle = area.shape.tiles().next().ok_or("an empty area")?;
    let monsters = world.monster_count();
    let mut open = Vec::new();
    let mut last = memory();
    for hundred in 1..=FILL {
        let start = Instant::now();
        for _ in 0..copies {
            let copy = world.open_instance(ground);
            open.push(copy.map_err(|refusal| format!("{refusal:?}"))?);
        }
        let took = start.elapsed().as_secs_f64() * 1000.0;
        let now = memory();
        println!(
            "{name}, {tiles} tiles: {} copies, {:.1} KB for each of the last {copies}, {:.2} ms to open one",
            hundred * copies,
            (now - last) / f64::from(copies),
            took / f64::from(copies),
        );
        last = now;
    }
    let each = (world.monster_count() - monsters) / open.len().max(1);
    println!("{each} monsters in each");

    // One player on the map, and then one in each of some copies.
    let alone = play(&mut world, &[middle]);
    let before = memory();
    let places: Vec<_> = open
        .iter()
        .take(copies as usize)
        .filter_map(|&copy| world.place_in_instance(copy, middle))
        .collect();
    let took = play(&mut world, &places);
    println!(
        "30 s with a player: {alone:.0} ms on the map, {:.0} ms in each copy, {:.0} KB more for each",
        took / f64::from(copies),
        (memory() - before) / f64::from(copies),
    );
    let start = Instant::now();
    let closed = open.iter().filter(|&&it| world.close_instance(it)).count();
    let took = start.elapsed().as_secs_f64() * 1000.0;
    println!(
        "{closed} closed, {:.2} ms each; {} monsters more than before",
        took / f64::from(u32::try_from(closed)?),
        world.monster_count() - monsters,
    );
    Ok(())
}

/// Has a player stand at each place for half a minute. Tells how long it took,
/// in milliseconds.
fn play(world: &mut World, places: &[Position]) -> f64 {
    let players: Vec<_> = places
        .iter()
        .map(|&place| {
            let mut hero = Creature::new("Hero", place, 1_000_000);
            hero.kind = CreatureKind::Player(Box::<Player>::default());
            world.add_creature(hero)
        })
        .collect();
    let start = Instant::now();
    let until = world.now() + 30_000;
    while let Some(next) = world.next_due_at().filter(|&next| next <= until) {
        world.take_due(next);
        world.take_events();
    }
    world.set_time(until);
    let took = start.elapsed().as_secs_f64() * 1000.0;
    for player in players {
        world.remove_creature(player);
    }
    world.take_events();
    took
}
