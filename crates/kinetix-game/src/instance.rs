// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Copies of a part of the map for a few players alone.
//!
//! A copy has places of its own, east of everything on the map, but no tiles:
//! what lies there is read from the map at the place it is a copy of. Only its
//! monsters and what changes on its ground take memory.

use std::{ops::RangeInclusive, sync::Arc};

use kinetix_core::{Attributes, MAX_FLOOR, Position};
use kinetix_data::{
    map::{BaseMap, Tile},
    otbm::{OtbmError, RawDetails, RawItem, RawTile},
    zones::{Shape, Zone, ZoneKind},
};
use slotmap::{Key, KeyData, SlotMap, new_key_type};
use thiserror::Error;

use crate::{Creature, CreatureId, ItemRef, Place, World, visit::Owner};

new_key_type! {
    /// Identifies a copy. That of a closed one never matches a later one.
    pub struct InstanceId;
}

impl InstanceId {
    /// A number that names it, for scripts.
    #[must_use]
    pub fn number(self) -> u64 {
        self.data().as_ffi()
    }

    #[must_use]
    pub fn from_number(number: u64) -> Self {
        KeyData::from_ffi(number).into()
    }
}

const CELL_BITS: u16 = 4;
/// Cells in a row of the world.
const WORLD_CELLS: u16 = 1 << (16 - CELL_BITS);
/// Scenery kept around the area on each side, in cells, so that who stands on
/// its edge sees no end and nobody is heard in the next copy.
const MARGIN: u16 = 2;
/// The mark, as those of quests, of what nobody may take from a copy.
const HELD: u16 = u16::MAX;

/// An area that may be copied.
#[derive(Debug)]
pub struct Ground {
    pub zone: Zone,
    pub shape: Shape,
    /// A tile of it to show on the map.
    pub middle: Position,
    /// The first column and row of cells that a copy shows.
    corner: (u16, u16),
    /// Where one goes who leaves a copy. Without it, to the same place of the
    /// map, which in the room of a boss may be amid the fight of others.
    exit: Option<Position>,
    /// Where its monsters are born, once someone asked.
    cradles: Option<Arc<[u32]>>,
}

#[derive(Debug)]
struct Instance {
    ground: usize,
    plot: usize,
    cradles: Box<[u32]>,
    owner: Owner,
    /// Since when nobody who was there is there any more.
    empty_since: Option<u64>,
}

/// The areas, and their copies on a board of equal plots.
#[derive(Debug, Default)]
pub(crate) struct Instances {
    pub(crate) grounds: Vec<Ground>,
    open: SlotMap<InstanceId, Instance>,
    /// What each plot has. Only grows, up to the most ever open at once.
    plots: Vec<Option<InstanceId>>,
    /// Tiles that are not in a copy as the file of the map has them.
    settled: BaseMap,
    /// The first column of cells of the board.
    first: u16,
    /// Side of a plot, in cells.
    side: u16,
    /// Plots in a row, and in all.
    across: usize,
    most: usize,
}

/// What to take from a place of a copy to have the place that it shows. Only
/// from the column `first` on are there copies.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct InstanceShift {
    pub first: u16,
    pub x: u16,
    /// Goes around the world when the copy is north of what it shows.
    pub y: u16,
}

/// Why there is no copy for someone, in the words the player reads.
#[derive(Clone, Copy, Debug, Error, PartialEq, Eq)]
pub enum InstanceRefusal {
    #[error("There is no instance here.")]
    Unknown,
    #[error("All instances of this place are taken. Try again when one of them ends.")]
    Busy,
    /// No place is left for another copy of any area.
    #[error("There is no room for another instance now. Please try again later.")]
    Full,
    #[error("Go to the edge of the hunting ground to enter the instance.")]
    TooFar,
    #[error("You need {0} blessings to enter the instance.")]
    Blessings(u8),
    #[error("You cannot enter an instance with a red or black skull.")]
    Skull,
    #[error("You cannot enter an instance while you fight another player.")]
    Fighting,
    #[error("Your hunting time in instances is over for today.")]
    NoTime,
    /// With the seconds left.
    #[error("You may enter the instance again in {0} seconds.")]
    Again(u32),
}

/// The tile closest to the middle of an area, on the floor nearest to the
/// surface.
fn middle_of(shape: &Shape) -> Option<Position> {
    let tiles: Vec<_> = shape.tiles().collect();
    let floor = tiles.iter().map(|at| at.z).min_by_key(|z| z.abs_diff(7))?;
    let tiles = || tiles.iter().filter(|at| at.z == floor);
    let amount = u64::try_from(tiles().count()).ok()?;
    let x = tiles().map(|at| u64::from(at.x)).sum::<u64>() / amount;
    let y = tiles().map(|at| u64::from(at.y)).sum::<u64>() / amount;
    let away = |at: &&Position| u64::from(at.x).abs_diff(x) + u64::from(at.y).abs_diff(y);
    tiles().min_by_key(away).copied()
}

impl Instances {
    fn chart(&mut self, map: &BaseMap, zones: Vec<Zone>) {
        let mut side = 0;
        let mut grounds = Vec::new();
        for zone in zones.into_iter().filter(|it| it.kind != ZoneKind::Common) {
            let tiles = map
                .zones
                .iter()
                .filter(|(_, zone_of)| *zone_of == zone.number);
            let shape: Shape = tiles.map(|&(at, _)| at).collect();
            let (Some((low, high)), Some(middle)) = (shape.bounds(), middle_of(&shape)) else {
                continue;
            };
            let cell = |at: u16| at >> CELL_BITS;
            let corner = (
                cell(low.x).saturating_sub(MARGIN),
                cell(low.y).saturating_sub(MARGIN),
            );
            let wide = cell(high.x) - corner.0;
            let tall = cell(high.y) - corner.1;
            side = side.max(wide.max(tall) + MARGIN + 1);
            grounds.push(Ground {
                zone,
                shape,
                middle,
                corner,
                exit: None,
                cradles: None,
            });
        }
        let first = map.cells_across() + MARGIN;
        // The last cells stay empty, so that nothing near them is out of the world.
        let room = |from: u16| usize::from(WORLD_CELLS.saturating_sub(from + 1) / side.max(1));
        let across = room(first);
        *self = Self {
            most: if side == 0 { 0 } else { across * room(0) },
            grounds,
            first,
            side,
            across,
            ..Self::default()
        };
    }

    /// The plot of a place, if it is on the board.
    fn plot_of(&self, at: Position) -> Option<usize> {
        let column = (at.x >> CELL_BITS).checked_sub(self.first)?;
        let column = usize::from(column.checked_div(self.side)?);
        let row = usize::from((at.y >> CELL_BITS) / self.side);
        (column < self.across).then_some(row * self.across + column)
    }

    fn at(&self, place: Position) -> Option<(InstanceId, &Instance, &Ground)> {
        let id = (*self.plots.get(self.plot_of(place)?)?)?;
        let instance = self.open.get(id)?;
        Some((id, instance, self.grounds.get(instance.ground)?))
    }

    /// How far a plot is from what it shows, in tiles.
    fn shift(&self, plot: usize, ground: &Ground) -> Option<(u16, u16)> {
        let column = u16::try_from(plot.checked_rem(self.across)?).ok()?;
        let row = u16::try_from(plot.checked_div(self.across)?).ok()?;
        let shift = |cell: u16, from: u16| Some(cell.checked_sub(from)? << CELL_BITS);
        Some((
            shift(self.first + column * self.side, ground.corner.0)?,
            // A plot may be north of what it shows: it goes around the world.
            (row * self.side).wrapping_sub(ground.corner.1) << CELL_BITS,
        ))
    }

    /// The place on the map that a place of a copy shows.
    pub(crate) fn origin(&self, at: Position) -> Option<Position> {
        let (_, instance, ground) = self.at(at)?;
        let (dx, dy) = self.shift(instance.plot, ground)?;
        Some(Position::new(
            at.x.checked_sub(dx)?,
            at.y.wrapping_sub(dy),
            at.z,
        ))
    }

    /// The tile of the map at a place, be it a copy or not.
    pub(crate) fn tile<'a>(&'a self, map: &'a BaseMap, at: Position) -> Option<Tile<'a>> {
        map.tile(at).or_else(|| {
            let origin = self.origin(at)?;
            self.settled.tile(origin).or_else(|| map.tile(origin))
        })
    }

    /// Whether some copy shows a place of the map.
    fn shows(&self, at: Position) -> bool {
        let (column, row) = (at.x >> CELL_BITS, at.y >> CELL_BITS);
        self.grounds.iter().any(|ground| {
            let far =
                |cell: u16, from: u16| cell.checked_sub(from).is_some_and(|it| it < self.side);
            far(column, ground.corner.0) && far(row, ground.corner.1)
        })
    }
}

impl World {
    /// Takes note of the areas that may be copied, given all zones of the map.
    /// Tells the names of those without any tile.
    pub fn chart_instances(&mut self, zones: Vec<Zone>) -> Vec<Box<str>> {
        let used = |zone: &Zone| self.map.zones.iter().any(|&(_, it)| it == zone.number);
        let of_copies = zones.iter().filter(|it| it.kind != ZoneKind::Common);
        let empty = of_copies.filter(|zone| !used(zone));
        let empty = empty.map(|zone| zone.name.clone()).collect();
        self.instances.chart(&self.map, zones);
        empty
    }

    /// Decides how the copies will look, once scripts and the owner of the
    /// server put on the map what its file does not have, such as the marks of
    /// doors. What lies there for the taking is held in place in a copy, as
    /// each new one would bring it again.
    ///
    /// Finds where the hunts are gone into too, and tells the names of those
    /// with no way in.
    ///
    /// # Errors
    /// Fails if there is more on the map than one can have.
    pub fn settle_instances(&mut self) -> Result<Vec<Box<str>>, OtbmError> {
        let shown = self.map.tiles().filter(|&(at, _)| self.instances.shows(at));
        let tiles: Vec<_> = shown
            .filter_map(|(at, tile)| {
                let mut is_other = self.piles.contains_key(&at);
                let mut items = Vec::new();
                for item in self.stack(at)? {
                    let mut raw = self.raw_of(&item);
                    let holds = raw
                        .details
                        .as_ref()
                        .is_some_and(|it| !it.contents.is_empty());
                    let kind = self.types.get(raw.type_id);
                    if holds || kind.is_some_and(|kind| kind.takeable) {
                        let details = raw.details.get_or_insert_default();
                        if details.unique_id == 0 {
                            details.unique_id = HELD;
                            is_other = true;
                        }
                    }
                    items.push(raw);
                }
                is_other.then(|| RawTile {
                    position: at,
                    flags: tile.flags(),
                    house_id: tile.house_id().unwrap_or(0),
                    items,
                    zones: Vec::new(),
                })
            })
            .collect();
        self.instances.settled = BaseMap::from_tiles(&tiles, &self.types)?;
        Ok(self.chart_edges())
    }

    /// An item as a map file would have it.
    fn raw_of(&self, item: &ItemRef<'_>) -> RawItem {
        let details = match item {
            ItemRef::Map(item) => item.details.map(|details| RawDetails {
                amount: details.amount,
                action_id: details.action_id,
                unique_id: details.unique_id,
                door_or_depot_id: details.door_or_depot_id,
                destination: details.destination,
                text: details.text.as_deref().unwrap_or_default().to_owned(),
                contents: item
                    .contents()
                    .map(|it| self.raw_of(&ItemRef::Map(it)))
                    .collect(),
            }),
            ItemRef::Own(own) => {
                let marks = item.marks();
                let attributes = own.attributes();
                let door = attributes.and_then(|it| it.number(Attributes::DOOR));
                let text = attributes.and_then(|it| it.text(Attributes::TEXT));
                let inside = own.contents().and_then(|it| self.container(it));
                let inside = inside.into_iter().flat_map(|it| it.items());
                Some(RawDetails {
                    amount: own.count(),
                    action_id: marks.action_id,
                    unique_id: marks.unique_id,
                    door_or_depot_id: door.and_then(|it| u16::try_from(it).ok()).unwrap_or(0),
                    destination: attributes.and_then(|it| it.position(Attributes::DESTINATION)),
                    text: text.unwrap_or_default().to_owned(),
                    contents: inside.map(|it| self.raw_of(&it)).collect(),
                })
            }
        };
        RawItem {
            type_id: item.type_id(),
            details: details.map(Box::new),
        }
    }

    /// Whether what a quest needs works at a place: everywhere, but for the
    /// copies of areas whose rules say no.
    #[must_use]
    pub fn has_quests_at(&self, at: Position) -> bool {
        let ground = self.instances.at(at).map(|(_, _, ground)| ground);
        ground.is_none_or(|ground| self.instance_rules.has_quests(&ground.zone))
    }

    /// How far the copy a place is in lies from what it shows.
    #[must_use]
    pub fn shift_at(&self, at: Position) -> Option<InstanceShift> {
        let (_, instance, ground) = self.instances.at(at)?;
        let (x, y) = self.instances.shift(instance.plot, ground)?;
        Some(InstanceShift {
            first: self.instances.first << CELL_BITS,
            x,
            y,
        })
    }

    /// The areas that may be copied, each known by its place here.
    #[must_use]
    pub fn instance_grounds(&self) -> &[Ground] {
        &self.instances.grounds
    }

    /// How many copies are open.
    #[must_use]
    pub fn instance_count(&self) -> usize {
        self.instances.open.len()
    }

    /// How many copies of an area are open.
    #[must_use]
    pub fn copies_of(&self, ground: usize) -> usize {
        let open = self.instances.open.values();
        open.filter(|it| it.ground == ground).count()
    }

    /// How many copies there is room for beside the map, of all areas together.
    #[must_use]
    pub fn most_instances(&self) -> usize {
        self.instances.most
    }

    /// What the rules say of areas that do not exist.
    #[must_use]
    pub fn instance_problems(&self) -> Vec<String> {
        let known = |name: &str| {
            let mut grounds = self.instances.grounds.iter();
            grounds.any(|it| it.zone.name.eq_ignore_ascii_case(name))
        };
        let lost = self.instance_rules.areas().filter(|name| !known(name));
        lost.map(|name| format!("there is no hunt or boss zone called {name:?}"))
            .collect()
    }

    /// The copy a place belongs to, scenery included.
    #[must_use]
    pub fn instance_at(&self, at: Position) -> Option<InstanceId> {
        self.instances.at(at).map(|(id, ..)| id)
    }

    /// The place on the map that a place of a copy shows, or the same one if it
    /// is no copy.
    #[must_use]
    pub fn true_place(&self, at: Position) -> Position {
        self.instances.origin(at).unwrap_or(at)
    }

    /// Sets where one goes who leaves a copy of an area.
    pub fn set_instance_exit(&mut self, ground: usize, exit: Position) {
        if let Some(ground) = self.instances.grounds.get_mut(ground) {
            ground.exit = Some(exit);
        }
    }

    /// Where someone at a place of a copy goes who leaves it.
    pub(crate) fn outside_of(&self, at: Position) -> Position {
        let ground = self.ground_of(at);
        let ground = ground.and_then(|it| self.instances.grounds.get(it));
        let exit = ground.and_then(|it| it.exit);
        exit.unwrap_or_else(|| self.true_place(at))
    }

    /// Where a copy has a place of the map. `None` if it does not show it.
    #[must_use]
    pub fn place_in_instance(&self, id: InstanceId, at: Position) -> Option<Position> {
        let instance = self.instances.open.get(id)?;
        let ground = self.instances.grounds.get(instance.ground)?;
        let (dx, dy) = self.instances.shift(instance.plot, ground)?;
        let place = Position::new(at.x.checked_add(dx)?, at.y.wrapping_add(dy), at.z);
        (self.instance_at(place) == Some(id)).then_some(place)
    }

    /// Turns places that a client told of into those of the copy its player is
    /// in, as it takes that for the original.
    pub fn from_view<'a>(&self, id: CreatureId, told: impl Iterator<Item = &'a mut Position>) {
        let here = self.creature(id).map(Creature::position);
        let Some(copy) = here.and_then(|here| self.instance_at(here)) else {
            return;
        };
        for place in told {
            if let Some(inside) = self.place_in_instance(copy, *place) {
                *place = inside;
            }
        }
    }

    /// Whether a place is in the area of a copy, and not in its scenery.
    #[must_use]
    pub fn is_inside_instance(&self, at: Position) -> bool {
        let ground = self.instances.at(at).map(|(_, _, ground)| ground);
        ground.is_some_and(|ground| ground.shape.contains(self.true_place(at)))
    }

    /// Whether going from one place to another stays in the area of a copy, if
    /// it begins there.
    pub(crate) fn stays_in_instance(&self, from: Position, to: Position) -> bool {
        !self.is_inside_instance(from)
            || self.is_inside_instance(to) && self.instance_at(from) == self.instance_at(to)
    }

    /// Makes a copy of an area, with all of its monsters.
    ///
    /// # Errors
    /// Tells why there is none.
    pub fn open_instance(&mut self, ground: usize) -> Result<InstanceId, InstanceRefusal> {
        self.open_instance_for(ground, Owner::default())
    }

    /// The same, for someone.
    pub(crate) fn open_instance_for(
        &mut self,
        ground: usize,
        owner: Owner,
    ) -> Result<InstanceId, InstanceRefusal> {
        let area = self.instances.grounds.get(ground);
        let area = area.ok_or(InstanceRefusal::Unknown)?;
        let most = self.instance_rules.most_open(&area.zone);
        if most.is_some_and(|most| self.copies_of(ground) >= most) {
            return Err(InstanceRefusal::Busy);
        }
        let cradles = self.cradles_of(ground).ok_or(InstanceRefusal::Unknown)?;
        let instances = &mut self.instances;
        let vacant = instances.plots.iter().position(Option::is_none);
        let plot = vacant.unwrap_or(instances.plots.len());
        if plot >= instances.most {
            return Err(InstanceRefusal::Full);
        }
        let id = instances.open.insert(Instance {
            ground,
            plot,
            cradles: Box::default(),
            owner,
            empty_since: None,
        });
        match instances.plots.get_mut(plot) {
            Some(place) => *place = Some(id),
            None => instances.plots.push(Some(id)),
        }
        let copies: Box<[u32]> = cradles
            .iter()
            .filter_map(|&cradle| self.copy_cradle(cradle, id))
            .collect();
        if let Some(instance) = self.instances.open.get_mut(id) {
            instance.cradles = copies;
        }
        Ok(id)
    }

    /// Where the monsters of an area are born.
    fn cradles_of(&mut self, ground: usize) -> Option<Arc<[u32]>> {
        let ground = self.instances.grounds.get_mut(ground)?;
        if let Some(known) = &ground.cradles {
            return Some(Arc::clone(known));
        }
        let all = (0_u32..).zip(&self.cradles);
        let inside = all.filter(|(_, cradle)| ground.shape.contains(cradle.position));
        let found: Arc<[u32]> = inside.map(|(number, _)| number).collect();
        ground.cradles = Some(Arc::clone(&found));
        Some(found)
    }

    /// Ends a copy, with everything in it. Refuses while a player is there.
    pub fn close_instance(&mut self, id: InstanceId) -> bool {
        let Some((middle, reach)) = self.extent_of(id) else {
            return false;
        };
        let there: Vec<_> = self
            .creatures_around(middle, reach, 0..=MAX_FLOOR)
            .filter(|&it| self.creature_is_in(it, id))
            .collect();
        let is_player =
            |&it: &CreatureId| self.creature(it).is_some_and(|it| it.player().is_some());
        if there.iter().any(is_player) {
            return false;
        }
        for creature in there {
            // Its place is not filled again.
            let monster = self.creature_mut(creature).and_then(Creature::monster_mut);
            let spawn = monster.and_then(|monster| monster.spawn.take());
            self.remove_creature(creature);
            if let Some(spawn) = spawn {
                self.free_cradle(spawn);
            }
        }
        let changed = self.piles.keys().copied();
        let changed: Vec<_> = changed
            .filter(|&at| self.instance_at(at) == Some(id))
            .collect();
        for at in changed {
            for item in self.clear_ground(at) {
                // What someone laid there goes to the same place of the map, so
                // that nobody loses anything.
                let kind = self.types.get(item.type_id);
                let is_held = ItemRef::Own(&item).marks().unique_id != 0;
                if !is_held && kind.is_some_and(|kind| kind.takeable) {
                    let place = Place::Ground(self.true_place(at));
                    self.put(place, item);
                } else {
                    self.destroy(item);
                }
            }
            self.piles.remove(&at);
        }
        let instances = &self.instances;
        let is_here = |at: Position| instances.at(at).is_some_and(|(it, ..)| it == id);
        self.dug.retain(|&at, _| !is_here(at));
        self.browsers.retain(|&at, _| !is_here(at));
        if let Some(instance) = self.instances.open.remove(id) {
            // Those of the monsters that died wait for the time of their return.
            for &cradle in &instance.cradles {
                self.retire_cradle(cradle);
            }
            if let Some(plot) = self.instances.plots.get_mut(instance.plot) {
                *plot = None;
            }
        }
        true
    }

    fn creature_is_in(&self, creature: CreatureId, id: InstanceId) -> bool {
        let creature = self.creature(creature);
        creature.is_some_and(|it| self.instance_at(it.position()) == Some(id))
    }

    /// The middle of a copy and how far from it everything there is.
    fn extent_of(&self, id: InstanceId) -> Option<(Position, u16)> {
        let instances = &self.instances;
        let plot = instances.open.get(id)?.plot;
        let column = u16::try_from(plot.checked_rem(instances.across)?).ok()?;
        let row = u16::try_from(plot.checked_div(instances.across)?).ok()?;
        let half = (instances.side << CELL_BITS) / 2;
        let x = ((instances.first + column * instances.side) << CELL_BITS) + half;
        let y = ((row * instances.side) << CELL_BITS) + half;
        Some((Position::new(x, y, 0), half))
    }

    /// The area that a place of a copy shows a part of.
    #[must_use]
    pub fn ground_of(&self, at: Position) -> Option<usize> {
        self.instances.at(at).map(|(_, it, _)| it.ground)
    }

    pub(crate) fn ground_of_copy(&self, id: InstanceId) -> Option<usize> {
        self.instances.open.get(id).map(|it| it.ground)
    }

    pub(crate) fn kind_of(&self, id: InstanceId) -> Option<ZoneKind> {
        let ground = self.instances.grounds.get(self.ground_of_copy(id)?)?;
        Some(ground.zone.kind)
    }

    pub(crate) fn owner_of(&self, id: InstanceId) -> Option<Owner> {
        self.instances.open.get(id).map(|it| it.owner)
    }

    pub(crate) fn set_owner(&mut self, id: InstanceId, owner: Owner) {
        if let Some(instance) = self.instances.open.get_mut(id) {
            instance.owner = owner;
        }
    }

    pub(crate) fn set_empty_since(&mut self, id: InstanceId, since: Option<u64>) {
        if let Some(instance) = self.instances.open.get_mut(id) {
            instance.empty_since = since;
        }
    }

    /// Copies that are empty since a time that `is_long` tells apart.
    pub(crate) fn empty_instances(&self, is_long: impl Fn(u64) -> bool) -> Vec<InstanceId> {
        let open = self.instances.open.iter();
        open.filter(|(_, it)| it.empty_since.is_some_and(&is_long))
            .map(|(id, _)| id)
            .collect()
    }

    /// The open copies of an area, and whose they are.
    pub(crate) fn open_copies(
        &self,
        ground: usize,
    ) -> impl Iterator<Item = (InstanceId, Owner)> + '_ {
        let open = self.instances.open.iter();
        let open = open.filter(move |(_, it)| it.ground == ground);
        open.map(|(id, it)| (id, it.owner))
    }

    /// The area of the room of a boss that has a place of the map.
    #[must_use]
    pub fn boss_ground(&self, at: Position) -> Option<usize> {
        let mut grounds = self.instances.grounds.iter();
        grounds.position(|it| it.zone.kind == ZoneKind::Boss && it.shape.contains(at))
    }

    /// Why no other copy of an area may be opened now.
    #[must_use]
    pub fn why_no_copy(&self, ground: usize) -> Option<InstanceRefusal> {
        (!self.has_room_for_copy(ground)).then_some(InstanceRefusal::Busy)
    }

    /// Whether another copy of an area may be opened now.
    pub(crate) fn has_room_for_copy(&self, ground: usize) -> bool {
        let area = self.instances.grounds.get(ground);
        let most = area.and_then(|area| self.instance_rules.most_open(&area.zone));
        area.is_some()
            && self.instances.open.len() < self.instances.most
            && most.is_none_or(|most| self.copies_of(ground) < most)
    }

    /// Players in a copy.
    #[must_use]
    pub fn players_in_instance(&self, id: InstanceId) -> Vec<CreatureId> {
        let all: RangeInclusive<u8> = 0..=MAX_FLOOR;
        let Some((middle, reach)) = self.extent_of(id) else {
            return Vec::new();
        };
        self.creatures_around(middle, reach, all)
            .filter(|&it| self.creature_is_in(it, id))
            .filter(|&it| self.creature(it).is_some_and(|it| it.player().is_some()))
            .collect()
    }
}
