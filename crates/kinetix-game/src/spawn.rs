// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Monsters that are born in their places again and again.

use std::{collections::BTreeSet, sync::Arc};

use kinetix_core::Position;
use kinetix_data::spawns::Spawn;

use crate::{
    Creature, CreatureId, GameEvent, World, agenda::Due, combat::effect, monster::MonsterKind,
};

/// A place where a monster is born.
#[derive(Debug)]
pub(crate) struct Cradle {
    pub(crate) kind: Arc<MonsterKind>,
    pub(crate) position: Position,
    seconds: u32,
    /// Whether it is somewhere monsters return twice as fast today.
    hastened: bool,
    /// Whether nothing is born there for now.
    barren: bool,
    /// Whether it is in a copy of a part of the map.
    copied: bool,
    /// Whether the copy it was in is over.
    retired: bool,
}

impl Cradle {
    pub(crate) fn is_copied(&self) -> bool {
        self.copied
    }
}

/// A place where another monster is born now and then.
#[derive(Clone, Debug)]
pub(crate) struct Varying {
    /// The others only come while this is who the place has.
    usual: Arc<MonsterKind>,
    /// Each with how often of ten thousand births.
    others: Arc<[(Arc<MonsterKind>, u16)]>,
}

/// Farthest anyone sees on a floor.
const SIGHT: u16 = 9;
/// Warnings before a monster appears in front of someone, and their pace.
const WARNINGS: u8 = 3;
const WARNING_MS: u64 = 1400;

impl World {
    /// Makes a kind of monster known, replacing any other of the same name.
    pub fn define_monster(&mut self, mut kind: MonsterKind) {
        let named = if kind.key.is_empty() {
            &kind.name
        } else {
            &kind.key
        };
        kind.key = named.to_lowercase().into();
        if let Some(boss) = &kind.boss {
            self.bosses.insert(boss.race, Arc::clone(&kind.key));
        }
        if let Some(beast) = &kind.beast {
            self.beasts.insert(beast.race, Arc::clone(&kind.key));
        }
        self.kinds.insert(Arc::clone(&kind.key), Arc::new(kind));
    }

    /// Adds to what the monsters of a kind may leave.
    pub fn add_loot(&mut self, name: &str, loot: Vec<crate::Drop>) -> bool {
        let kind = self.kinds.get_mut(name.to_lowercase().as_str());
        kind.map(|kind| Arc::make_mut(kind).loot.extend(loot))
            .is_some()
    }

    /// Changes the light around the monsters of a kind.
    pub fn set_kind_light(&mut self, name: &str, light: (u8, u8)) -> bool {
        let kind = self.kinds.get_mut(name.to_lowercase().as_str());
        kind.map(|kind| Arc::make_mut(kind).light = light).is_some()
    }

    /// How many monsters there are in the world.
    #[must_use]
    pub fn monster_count(&self) -> usize {
        let creatures = self.creatures.values();
        creatures.filter(|it| it.monster().is_some()).count()
    }

    /// Tells scripts more about the monsters of a kind born from now on.
    pub fn heed_kind(&mut self, name: &str, what: crate::Heeds) -> bool {
        let kind = self.kinds.get_mut(name.to_lowercase().as_str());
        kind.map(|kind| {
            let kind = Arc::make_mut(kind);
            kind.heeds = kind.heeds.with(what);
        })
        .is_some()
    }

    #[must_use]
    pub fn monster_kind(&self, name: &str) -> Option<&Arc<MonsterKind>> {
        self.kinds.get(name.to_lowercase().as_str())
    }

    /// How many monster kinds are known.
    #[must_use]
    pub fn monster_kinds(&self) -> usize {
        self.kinds.len()
    }

    /// Fills the world with monsters. Returns how many were born and the
    /// names nobody defined.
    pub fn populate(&mut self, spawns: &[Spawn]) -> (usize, BTreeSet<Arc<str>>) {
        let mut unknown = BTreeSet::new();
        let mut born = 0;
        self.cradles.reserve(spawns.len());
        for spawn in spawns {
            let Some(kind) = self.monster_kind(&spawn.name).cloned() else {
                unknown.insert(Arc::clone(&spawn.name));
                continue;
            };
            if !self.traits(spawn.position).has_ground() {
                continue;
            }
            let Ok(number) = u32::try_from(self.cradles.len()) else {
                break;
            };
            let mut others = Vec::new();
            for (name, part) in &spawn.others {
                match self.monster_kind(name) {
                    Some(kind) => others.push((Arc::clone(kind), *part)),
                    None => _ = unknown.insert(Arc::clone(name)),
                }
            }
            if !others.is_empty() {
                let (usual, others) = (Arc::clone(&kind), others.into());
                self.varying.insert(number, Varying { usual, others });
            }
            let mut creature = Creature::monster_of(Arc::clone(&kind), spawn.position);
            if let Some(monster) = creature.monster_mut() {
                monster.spawn = Some(number);
            }
            self.cradles.push(Cradle {
                kind,
                position: spawn.position,
                seconds: spawn.seconds,
                hastened: false,
                barren: false,
                copied: false,
                retired: false,
            });
            // Nobody is there yet to see it, so nobody has to be told.
            self.place(creature);
            born += 1;
        }
        (born, unknown)
    }

    /// Makes in a copy of the map a place like another, with its monster.
    pub(crate) fn copy_cradle(&mut self, of: u32, copy: crate::InstanceId) -> Option<u32> {
        let original = self.cradles.get(of as usize)?;
        let position = self.place_in_instance(copy, original.position)?;
        let kind = Arc::clone(&original.kind);
        let cradle = Cradle {
            kind: Arc::clone(&kind),
            position,
            copied: true,
            ..*original
        };
        let barren = cradle.barren;
        let number = match self.free_cradles.pop() {
            Some(number) => {
                *self.cradles.get_mut(number as usize)? = cradle;
                number
            }
            None => {
                self.cradles.push(cradle);
                u32::try_from(self.cradles.len() - 1).ok()?
            }
        };
        if let Some(varying) = self.varying.get(&of).cloned() {
            self.varying.insert(number, varying);
        }
        if barren {
            self.await_birth(number);
            return Some(number);
        }
        let mut creature = Creature::monster_of(self.who_is_born(number, kind), position);
        if let Some(monster) = creature.monster_mut() {
            monster.spawn = Some(number);
        }
        // Nobody is there yet to see it.
        self.place(creature);
        Some(number)
    }

    /// Lets go of a place in a copy that is over. While its monster is due to
    /// return, the place is only let go when the time comes.
    pub(crate) fn retire_cradle(&mut self, number: u32) {
        if let Some(cradle) = self.cradles.get_mut(number as usize) {
            cradle.retired = true;
        }
    }

    /// Lets another copy use a place that nobody is due to return to.
    pub(crate) fn free_cradle(&mut self, number: u32) {
        self.varying.remove(&number);
        self.free_cradles.push(number);
    }

    /// Monsters return faster from now on in the areas picked for it, and only
    /// there.
    pub(crate) fn hasten_births(&mut self) {
        for cradle in &mut self.cradles {
            let place = self.instances.origin(cradle.position);
            let area = self.atlas.area_at(place.unwrap_or(cradle.position));
            // ASSUMED(15.40): not those of bosses.
            cradle.hastened = cradle.kind.boss.is_none()
                && area.is_some_and(|area| self.survey.improved.contains(&area));
        }
    }

    /// Where each monster of the bestiary is born: its number there, the place
    /// and how many seconds it takes to return.
    pub fn birthplaces(&self) -> impl Iterator<Item = (u16, Position, u32)> + '_ {
        let cradles = self.cradles.iter();
        let cradles = cradles.filter(|cradle| !cradle.barren && !cradle.copied);
        cradles.filter_map(|cradle| {
            let beast = cradle.kind.beast.as_ref()?;
            Some((beast.race, cradle.position, cradle.seconds))
        })
    }

    /// The places of a region where monsters are born: their number and the
    /// name of who is born there, empty where nobody is for now.
    #[must_use]
    pub fn births_in(&self, region: usize) -> Vec<(u32, Arc<str>)> {
        let cradles = (0_u32..).zip(&self.cradles);
        // As those of copies come and go, they are never changed.
        let region = self.regions.get(region);
        cradles
            .filter(|(_, it)| region.is_some_and(|region| region.contains(it.position)))
            .map(|(number, it)| match it.barren {
                true => (number, "".into()),
                false => (number, Arc::clone(&it.kind.key)),
            })
            .collect()
    }

    /// Changes who is born in some places from now on, or that nobody is.
    /// Who is there now goes, and the others come. Returns how many of the
    /// changes made sense.
    pub fn change_births(&mut self, changes: &[(u32, Option<String>)]) -> usize {
        let mut changed = BTreeSet::new();
        for (number, name) in changes {
            let kind = name.as_ref().map(|name| self.monster_kind(name).cloned());
            let Some(cradle) = self.cradles.get_mut(*number as usize) else {
                continue;
            };
            match kind {
                Some(Some(kind)) => {
                    cradle.kind = kind;
                    cradle.barren = false;
                }
                Some(None) => continue,
                None => cradle.barren = true,
            }
            changed.insert(*number);
        }
        // Those that are dead come back as what the place now has.
        let there: Vec<_> = self
            .creatures
            .iter()
            .filter_map(|(id, it)| Some((id, it.monster()?.spawn?)))
            .filter(|(_, spawn)| changed.contains(spawn))
            .collect();
        for (id, spawn) in there {
            if let Some(monster) = self.creatures.get_mut(id).and_then(Creature::monster_mut) {
                monster.spawn = None;
            }
            self.remove_creature(id);
            if self.cradles.get(spawn as usize).is_some_and(|it| it.barren) {
                self.await_birth(spawn);
            } else {
                self.birth(spawn, 0);
            }
        }
        changed.len()
    }

    /// Creates a monster near a place, with an owner if it is a summon.
    pub fn create_monster(
        &mut self,
        name: &str,
        position: Position,
        master: Option<CreatureId>,
        anywhere: bool,
    ) -> Option<CreatureId> {
        let kind = Arc::clone(self.monster_kind(name)?);
        let mut creature = Creature::monster_of(kind, position);
        creature.master = master.map(|master| self.leader(master));
        self.toughen(&mut creature);
        let id = if anywhere {
            self.traits(position)
                .has_ground()
                .then(|| self.add_creature(creature))?
        } else {
            self.enter(creature, [position])?
        };
        if let Some(master) = self.creature(id)?.master {
            self.note_summon(master, id);
        }
        let place = self.creature(id)?.position;
        if let Some(monster) = self.creatures.get_mut(id).and_then(Creature::monster_mut) {
            monster.home = place;
        }
        self.wake(id);
        Some(id)
    }

    /// Turns a monster into one of another kind, where it stands.
    pub fn become_kind(&mut self, id: CreatureId, name: &str, heal: bool) -> bool {
        let Some(kind) = self.monster_kind(name).cloned() else {
            return false;
        };
        let Some(creature) = self.creatures.get_mut(id) else {
            return false;
        };
        let most = creature.max_health();
        let Some(monster) = creature.monster_mut() else {
            return false;
        };
        monster.kind = Arc::clone(&kind);
        // It has other attacks now; its clock begins again.
        monster.mind = None;
        creature.awake = false;
        creature.name = Arc::clone(&kind.name);
        creature.outfit = kind.outfit;
        creature.speed = kind.speed;
        creature.heeds = creature.heeds.with(kind.heeds);
        if heal {
            creature.set_max_health(kind.max_health);
            creature.gain_health(u32::MAX);
            creature.lose_health(kind.missing.min(kind.max_health.saturating_sub(1)));
        } else {
            creature.set_max_health(most);
        }
        self.begin_fray(id);
        self.refresh_speed(id);
        self.emit(GameEvent::Renewed { id });
        self.wake(id);
        true
    }

    /// Those that serve a creature.
    pub fn summons(&self, id: CreatureId) -> impl Iterator<Item = CreatureId> + '_ {
        let known = self.summons.get(&id).into_iter().flatten().copied();
        known.filter(move |&summon| {
            self.creature(summon)
                .is_some_and(|summon| summon.master == Some(id))
        })
    }

    /// Makes a monster serve someone, or no one.
    pub fn set_master(&mut self, id: CreatureId, master: Option<CreatureId>) {
        // No one tames what the soulpit called, nor a warden.
        if self.is_soul(id) || self.is_warden(id) {
            return;
        }
        let master = master.map(|master| self.leader(master));
        let Some(creature) = self.creatures.get_mut(id) else {
            return;
        };
        if creature.player().is_some() || master == Some(id) {
            return;
        }
        let before = creature.master.filter(|&before| Some(before) != master);
        if let Some(before) = before {
            self.list_summon(before, id, false);
        }
        let Some(creature) = self.creatures.get_mut(id) else {
            return;
        };
        let changed = creature.master != master;
        creature.master = master;
        creature.target = None;
        creature.following = master;
        if let Some(monster) = creature.monster_mut() {
            // It no longer fills the place it came from.
            let spawn = monster.spawn.take();
            if let Some(spawn) = spawn {
                self.await_birth(spawn);
            }
        }
        if let Some(master) = master {
            self.note_summon(master, id);
        }
        if changed {
            self.emit(GameEvent::MasterChanged { id });
        }
        self.wake(id);
    }

    fn note_summon(&mut self, master: CreatureId, summon: CreatureId) {
        let mut known = self.summons.remove(&master).unwrap_or_default();
        known.retain(|&other| other != summon && self.creatures.contains_key(other));
        known.push(summon);
        self.summons.insert(master, known);
        self.list_summon(master, summon, true);
    }

    /// Prepares the return of a monster that is gone.
    pub(crate) fn await_birth(&mut self, spawn: u32) {
        if let Some(cradle) = self.cradles.get(spawn as usize) {
            let whole = u64::from(cradle.seconds) * 1000;
            // Bosses take as long as always.
            let whole = match cradle.kind.boss {
                Some(_) => whole,
                None => {
                    let whole = self.festivity.wait(whole);
                    // Never negative, and the conversion stops at the limits.
                    #[allow(
                        clippy::cast_possible_truncation,
                        clippy::cast_precision_loss,
                        clippy::cast_sign_loss
                    )]
                    let whole = (whole as f64 / self.rules.rate_spawn) as u64;
                    whole
                }
            };
            let whole = if cradle.hastened { whole / 2 } else { whole };
            // The creature of the day returns twice as fast (CipSoft on the
            // forum of tibia.com, October 2018).
            let race = cradle.kind.beast.as_deref().map_or(0, |beast| beast.race);
            let is_todays = race != 0 && race == self.boosted.beast;
            let when = self.now + if is_todays { whole / 2 } else { whole };
            self.schedule(
                when,
                Due::Birth {
                    spawn,
                    warnings: WARNINGS,
                },
            );
        }
    }

    pub(crate) fn birth(&mut self, spawn: u32, warnings: u8) {
        let Some(cradle) = self.cradles.get(spawn as usize) else {
            return;
        };
        if cradle.retired {
            return self.free_cradle(spawn);
        }
        if cradle.barren {
            return self.await_birth(spawn);
        }
        let (kind, position) = (Arc::clone(&cradle.kind), cradle.position);
        let watched = self.is_watched(position);
        if watched && kind.shy {
            return self.await_birth(spawn);
        }
        if watched && warnings > 0 {
            self.show_effect(position, effect::TELEPORT);
            let warnings = warnings - 1;
            return self.schedule(self.now + WARNING_MS, Due::Birth { spawn, warnings });
        }
        let creature = Creature::monster_of(self.who_is_born(spawn, kind), position);
        let Some(id) = self.enter(creature, [position]) else {
            return self.await_birth(spawn);
        };
        if let Some(monster) = self.creatures.get_mut(id).and_then(Creature::monster_mut) {
            monster.home = position;
            monster.spawn = Some(spawn);
        }
        self.touch_newborn(id);
        if watched {
            self.wake(id);
        }
    }

    /// Who comes this time to a place that usually has `kind`.
    fn who_is_born(&mut self, spawn: u32, kind: Arc<MonsterKind>) -> Arc<MonsterKind> {
        let Some(varying) = self.varying.get(&spawn) else {
            return kind;
        };
        if !Arc::ptr_eq(&varying.usual, &kind) {
            return kind;
        }
        let mut drawn = self.chance.below(10_000);
        for (other, part) in varying.others.iter() {
            match drawn.checked_sub(u32::from(*part)) {
                Some(left) => drawn = left,
                None => return Arc::clone(other),
            }
        }
        kind
    }

    /// Whether some player sees a tile from its own floor.
    pub(crate) fn is_watched(&self, position: Position) -> bool {
        self.creatures_around(position, SIGHT, position.z..=position.z)
            .any(|id| {
                self.creature(id)
                    .is_some_and(|creature| creature.player().is_some())
            })
    }
}
