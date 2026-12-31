// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What every server needs of using things, without a script: climbing
//! ladders, eating and drinking potions. A script about the same item is asked
//! instead.

use std::sync::Arc;

use kinetix_core::{Data, Position, Spot};
use kinetix_data::{items::Role, provisions::Potion};

use crate::{
    Affliction, Ailment, Creature, CreatureId, GameEvent, ItemHandle, MessageKind, Origin, Pointed,
    Refusal, Strength, UseOn, UseOrder, Work, World, combat::share,
};

/// Leads down to the sewers when it is used, and not when walked on.
const SEWER_GRATE: u16 = 435;
const EATING: u16 = 2803;
const DRINKING: u16 = 2787;
/// Set by who does not want empty flasks.
const NO_FLASKS: &str = "talkaction.potions.flask";

/// What the world does to every potion.
#[derive(Clone, Copy, Debug)]
pub(crate) struct Brewing {
    /// What they give back, in hundredths of the usual.
    percent: u32,
    /// Points more for each skill they change.
    bonus: i16,
    /// They are never used up.
    last: bool,
}

impl Default for Brewing {
    fn default() -> Self {
        Self {
            percent: 100,
            bonus: 0,
            last: false,
        }
    }
}

impl World {
    /// Makes every potion better, on top of what others did: what it gives
    /// back, in hundredths, and points for each skill it changes.
    pub fn strengthen_potions(&mut self, percent: u16, bonus: i16) {
        let brewing = &mut self.brewing;
        brewing.percent = share(brewing.percent, percent.into());
        brewing.bonus = brewing.bonus.saturating_add(bonus);
    }

    /// Whether potions are not used up, for everyone.
    pub fn keep_potions(&mut self, last: bool) {
        self.brewing.last = last;
    }

    /// Whether a player fights only for practice, as in the Tibiadrome. By the
    /// manual of the game (tibia.com, 5.3.14) it does not use up potions of
    /// health and mana, runes, arrows and bolts, gets no better at any skill
    /// and casts nothing that asks for soul points.
    pub fn practise(&mut self, id: CreatureId, practises: bool) {
        if let Some(player) = self.creature_mut(id).and_then(Creature::player_mut) {
            player.practises = practises;
        }
    }

    #[must_use]
    pub fn practises(&self, id: CreatureId) -> bool {
        let player = self.creature(id).and_then(Creature::player);
        player.is_some_and(|player| player.practises)
    }

    /// Uses something no script was asked about.
    pub fn use_unscripted(&mut self, id: CreatureId, order: UseOrder, may_walk: bool, now: u64) {
        let is_ladder = order.type_id == SEWER_GRATE
            || self
                .types
                .get(order.type_id)
                .is_some_and(|kind| kind.role == Role::Ladder);
        let itself = matches!(order.on, UseOn::Itself { .. });
        let result = if let (true, true, Spot::Tile(at)) = (is_ladder, itself, order.spot) {
            self.note_use(id, &order, now);
            self.climb(id, at, order.type_id == SEWER_GRATE)
        } else if itself && self.provisions.foods.contains_key(&order.type_id) {
            self.note_use(id, &order, now);
            self.eat(id, order)
        } else if let Some(potion) = self.provisions.potions.get(&order.type_id) {
            let potion = Arc::clone(potion);
            self.drink(id, order, &potion, (may_walk, now))
        } else {
            return self.use_by_default(id, order);
        };
        if let Err(reason) = result {
            self.refuse(id, reason);
        }
    }

    fn climb(&mut self, id: CreatureId, at: Position, down: bool) -> Result<(), Refusal> {
        let to = if down {
            at.offset(0, 0, 1)
        } else {
            self.top_of_ladder(at)
        };
        let to = to.ok_or(Refusal::NoRoom)?;
        self.check_zone(id, to)?;
        self.teleport(id, to)
    }

    /// Where who climbs a ladder gets to.
    #[must_use]
    pub fn top_of_ladder(&self, ladder: Position) -> Option<Position> {
        self.stand_beside(ladder.offset(0, 0, -1)?)
    }

    /// Where who comes out of a ladder or a hole stands.
    /// ASSUMED(15.40): south of it, as players know it. The order of the other
    /// sides is from Canary.
    pub(crate) fn stand_beside(&self, hole: Position) -> Option<Position> {
        const SIDES: [(i8, i8); 8] = [
            (0, 1),
            (0, -1),
            (1, 0),
            (-1, 0),
            (-1, 1),
            (1, 1),
            (-1, -1),
            (1, -1),
        ];
        let mut sides = SIDES.iter().filter_map(|&(x, y)| hole.offset(x, y, 0));
        sides.find(|&side| self.is_stand(side))
    }

    fn eat(&mut self, id: CreatureId, order: UseOrder) -> Result<(), Refusal> {
        const FULL: u64 = 1200;
        let food = self.provisions.foods.get(&order.type_id).cloned();
        let food = food.ok_or(Refusal::CannotUse)?;
        if food.seconds > 0 && self.food_left(id) + u64::from(food.seconds) >= FULL {
            self.tell(id, MessageKind::Failure, "You are full.");
            return Ok(());
        }
        let pointed = self.used(id, &order).ok_or(Refusal::NotPossible)?;
        self.use_up(id, &pointed)?;
        if food.seconds > 0 {
            self.feed(id, food.seconds);
        }
        if let Some(position) = self.creature(id).map(Creature::position) {
            self.emit(GameEvent::Said {
                id,
                position,
                text: food.says,
                only: None,
            });
            self.sound_for(id, position, EATING);
        }
        Ok(())
    }

    fn drink(
        &mut self,
        id: CreatureId,
        order: UseOrder,
        potion: &Potion,
        (may_walk, now): (bool, u64),
    ) -> Result<(), Refusal> {
        let target = self.drinker(id, &order).ok_or(Refusal::CannotUse)?;
        if !self.aim(id, order, false, may_walk, now)? {
            return Ok(());
        }
        self.note_use(id, &order, now);
        let user = self.creature(id).ok_or(Refusal::NotPossible)?;
        let (here, player) = (user.position(), user.player().ok_or(Refusal::NotPossible)?);
        // ASSUMED(15.40): who gives a potion to another needs the level and
        // the vocation, and not who drinks it, as in Canary.
        let allowed = player.level >= potion.level && potion.vocations.allow(player.vocation);
        let lasts = self.brewing.last || player.practises && potion.restores();
        let wants_flask = !matches!(player.data.get(NO_FLASKS), Some(Data::Flag(true)));
        if !allowed && !self.has_access(id) {
            self.emit(GameEvent::Drank {
                id,
                position: here,
                text: potion.restriction().into(),
            });
            return Ok(());
        }
        let pointed = self.used(id, &order).ok_or(Refusal::NotPossible)?;
        // It goes first: nothing comes of a potion that is still there.
        if !lasts || !potion.becomes.is_empty() {
            self.use_up(id, &pointed)?;
            if potion.flask != 0 && wants_flask {
                // ASSUMED(15.40): from the ground it stays there.
                let ground = match order.spot {
                    Spot::Tile(position) => Some(position),
                    _ => None,
                };
                self.hand_out(id, potion.flask, ground);
            }
        }
        if let Some(&next) = self.chance.pick(&potion.becomes) {
            self.hand_out(id, next, None);
        }
        self.sound_for(id, here, DRINKING);
        self.take_effect(id, target, potion);
        if let Some((achievement, times)) = potion.achievement {
            self.strive(id, achievement, times.into());
        }
        Ok(())
    }

    /// Who drinks: only a potion that is aimed can be given to others.
    fn drinker(&self, id: CreatureId, order: &UseOrder) -> Option<CreatureId> {
        let is_player = |id: &CreatureId| {
            let creature = self.creature(*id);
            creature.is_some_and(|it| it.player().is_some())
        };
        let aimed = self.types.get(order.type_id)?.aimed;
        match order.on {
            UseOn::Itself { .. } => (!aimed).then_some(id),
            UseOn::Creature(target) => Some(target).filter(is_player),
            // The client may point at the tile where someone stands.
            UseOn::Thing {
                spot: Spot::Tile(at),
                ..
            } => {
                let there = self.creatures_at(at);
                there
                    .filter(|&other| !self.hides_from(other, id))
                    .last()
                    .filter(is_player)
            }
            UseOn::Thing { .. } => None,
        }
    }

    fn take_effect(&mut self, by: CreatureId, target: CreatureId, potion: &Potion) {
        let Some(position) = self.creature(target).map(Creature::position) else {
            return;
        };
        let brewing = self.brewing;
        if let Some((least, most)) = potion.health {
            let amount = self.chance.between(least, most);
            let amount = share(amount, brewing.percent);
            self.heal(target, amount, Some(by), Origin::Spell);
        }
        if let Some((least, most)) = potion.mana {
            let amount = self.chance.between(least, most);
            self.give_mana(target, share(amount, brewing.percent), None);
        }
        if potion.cures_poison {
            self.cure(target, Ailment::Poison);
        }
        if potion.shield > 0 {
            let shield = Affliction {
                work: Work::Shield(self.shield_strength(target)),
                ..Affliction::simple(
                    Ailment::ManaShield,
                    Some(potion.shield.saturating_mul(1000)),
                )
            };
            self.afflict(target, &shield, Some(by));
        }
        if let Some(boost) = potion.boost {
            let better = |points: i16| match points {
                0 => 0,
                points => points.saturating_add(brewing.bonus),
            };
            let strength = Strength {
                skills: boost.skills.map(better),
                magic: better(boost.magic),
                ..Strength::default()
            };
            let boost = Affliction {
                variant: variant_of(&strength),
                work: Work::Strength(Box::new(strength)),
                is_buff: true,
                ..Affliction::simple(
                    Ailment::Attributes,
                    Some(boost.seconds.saturating_mul(1000)),
                )
            };
            self.afflict(target, &boost, Some(by));
        }
        if potion.effect != 0 {
            self.show_effect(position, potion.effect);
        }
        if potion.becomes.is_empty() {
            self.emit(GameEvent::Drank {
                id: target,
                position,
                text: potion.says.clone(),
            });
        }
    }

    /// What a magic shield withstands, as that of the spell.
    fn shield_strength(&self, id: CreatureId) -> u32 {
        let Some(player) = self.creature(id).and_then(Creature::player) else {
            return 0;
        };
        // 7.6 for each level and 7 for each magic level.
        let strength = 300 + player.level * 76 / 10 + u32::from(self.magic_level(id)) * 7;
        strength.min(player.max_mana)
    }

    /// Takes one unit of what is eaten or drunk.
    fn use_up(&mut self, id: CreatureId, pointed: &Pointed) -> Result<(), Refusal> {
        let item = self.hold(pointed).ok_or(Refusal::NotPossible)?;
        self.remove_item(item, Some(1))?;
        self.note_supply(id, pointed.marks.type_id);
        Ok(())
    }

    /// Leaves an item on the ground, there or, when who gets it cannot carry
    /// it, where it stands.
    fn hand_out(&mut self, id: CreatureId, type_id: u16, ground: Option<Position>) {
        let Some(item): Option<ItemHandle> = self.create_item(type_id, 1) else {
            return;
        };
        let carried = ground.is_none() && self.hand_over(id, item).is_ok();
        let here = ground.or_else(|| Some(self.creature(id)?.position()));
        if let Some(here) = here.filter(|_| !carried) {
            // Someone always stands on something.
            let _ = self.lay_down(here, item);
        }
    }

    fn sound_for(&mut self, id: CreatureId, position: Position, sound: u16) {
        self.emit(GameEvent::Sound {
            position,
            sound,
            by: Some(id),
            only: Some(id),
        });
    }
}

/// Two of these do not add up. They are those of the dishes of Jean Pierre,
/// so that a dish and a potion do not either.
/// ASSUMED(15.40): from Canary.
fn variant_of(strength: &Strength) -> u32 {
    const MAGIC: u32 = 4;
    const MELEE: u32 = 5;
    const DISTANCE: u32 = 6;
    let [.., distance, _, _] = strength.skills;
    match (strength.magic, distance) {
        (0, 0) => MELEE,
        (0, _) => DISTANCE,
        _ => MAGIC,
    }
}
