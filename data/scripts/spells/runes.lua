-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Runes. How to write one: scripts/spells/README.md.
local areas = include("areas")

rune("Light Stone Shower Rune", {
	id = 180, item = 21351, group = "attack",
	vocations = { "druid", "monk", "paladin", "sorcerer" }, level = 1, magic_level = 0,
	cooldown = 2,
	aim = "tile", area = areas.circle1,
	element = "earth", effect = "stones", missile = "earth",
	damage = function(caster)
		local magic = math.min(caster.magic, 20)
		return caster.base + magic * 0.3 + 2, caster.base + magic * 0.45 + 3
	end,
})

rune("Lightest Missile Rune", {
	id = 179, item = 21352, group = "attack",
	vocations = { "druid", "monk", "paladin", "sorcerer" }, level = 1, magic_level = 0,
	cooldown = 2,
	aim = "target",
	element = "energy", effect = "energy hit", missile = "energy",
	damage = { magic = { 0.4, 0.8 }, plus = { 3, 5 } },
})

rune("Practise Magic Missile Rune", {
	id = 168, item = 17512, group = "attack",
	level = 1, magic_level = 0,
	cooldown = 2,
	aim = "target",
	element = "energy", effect = "energy hit", missile = "energy",
	damage = function()
		return 3, 5
	end,
})

rune("Poison Field Rune", {
	id = 26, item = 3172, group = "attack",
	level = 14, magic_level = 0,
	cooldown = 2,
	aim = "tile",
	element = "earth", effect = "green rings", missile = "poison", leaves = "poison field",
})

rune("Cure Poison Rune", {
	id = 31, item = 3153, group = "healing",
	level = 15, magic_level = 0,
	cooldown = 1,
	aim = "target",
	effect = "blue magic", cures = "poison",
})

rune("Fire Field Rune", {
	id = 25, item = 3188, group = "attack",
	level = 15, magic_level = 1,
	cooldown = 2,
	aim = "tile",
	element = "fire", effect = "burning", missile = "fire", leaves = "fire field",
})

rune("Light Magic Missile Rune", {
	id = 7, item = 3174, group = "attack",
	level = 15, magic_level = 0,
	cooldown = 2,
	aim = "target",
	element = "energy", effect = "energy hit", missile = "energy",
	damage = { magic = { 0.4, 0.81 }, plus = { 2, 4 } },
})

rune("Energy Field Rune", {
	id = 27, item = 3164, group = "attack",
	level = 18, magic_level = 3,
	cooldown = 2,
	aim = "tile",
	element = "energy", effect = "energy hit", missile = "energy", leaves = "energy field",
})

rune("Stalagmite Rune", {
	id = 77, item = 3179, group = "attack",
	level = 24, magic_level = 3,
	cooldown = 2,
	aim = "target",
	element = "earth", effect = "stones", missile = "small earth",
	damage = { magic = { 0.4, 1.59 }, plus = { 2, 10 } },
})

rune("Heavy Magic Missile Rune", {
	id = 8, item = 3198, group = "attack",
	level = 25, magic_level = 3,
	cooldown = 2,
	aim = "target",
	element = "energy", effect = "energy hit", missile = "energy",
	damage = { magic = { 0.4, 1.59 }, plus = { 2, 10 } },
})

rune("Poison Bomb Rune", {
	id = 91, item = 3173, group = "attack",
	level = 25, magic_level = 4,
	cooldown = 2,
	aim = "tile", area = areas.square1,
	element = "earth", effect = "green rings", missile = "poison", leaves = "poison field",
})

rune("Fire Bomb Rune", {
	id = 17, item = 3192, group = "attack",
	level = 27, magic_level = 5,
	cooldown = 2,
	aim = "tile", area = areas.square1,
	element = "fire", effect = "burning", missile = "fire", leaves = "fire field",
})

rune("Fireball Rune", {
	id = 15, item = 3189, group = "attack",
	level = 27, magic_level = 4,
	cooldown = 2,
	aim = "target",
	element = "fire", effect = "fire attack", missile = "fire",
	damage = { magic = { 1.81, 3 }, plus = { 10, 18 } },
})

rune("Holy Missile Rune", {
	id = 130, item = 3182, group = "attack",
	vocations = { "paladin" }, level = 27, magic_level = 4,
	cooldown = 2,
	aim = "target",
	element = "holy", effect = "holy area", missile = "small holy",
	damage = { magic = { 1.79, 3.75 }, plus = { 11, 24 } },
})

rune("Soulfire Rune", {
	id = 50, item = 3195, group = "attack",
	level = 27, magic_level = 7,
	cooldown = 2,
	aim = "target",
	element = "fire", effect = "burning", missile = "fire",
	over_time = { condition = "fire", every = 2, times = 10, each = 10 },
})

rune("Icicle Rune", {
	id = 114, item = 3158, group = "attack",
	level = 28, magic_level = 4,
	cooldown = 2,
	aim = "target",
	element = "ice", effect = "ice attack", missile = "small ice",
	damage = { magic = { 1.81, 3 }, plus = { 10, 18 } },
})

-- Vocation Adjustments Update 2026: Avalanche, Great Fireball, Thunderstorm and Stone Shower have the same base power, 50 (this rune had 45).
rune("Stone Shower Rune", {
	id = 116, item = 3175, group = "attack",
	level = 28, magic_level = 4,
	cooldown = 2,
	aim = "tile", area = areas.circle3,
	element = "earth", effect = "stones", missile = "earth",
	damage = { magic = { 1.2, 2.8 }, plus = { 7, 17 } },
})

-- Vocation Adjustments Update 2026: Avalanche, Great Fireball, Thunderstorm and Stone Shower have the same base power, 50 (this rune had 45).
rune("Thunderstorm Rune", {
	id = 117, item = 3202, group = "attack",
	level = 28, magic_level = 4,
	cooldown = 2,
	aim = "tile", area = areas.circle3,
	element = "energy", effect = "energy hit", missile = "energy ball",
	damage = { magic = { 1.2, 2.8 }, plus = { 7, 17 } },
})

rune("Poison Wall Rune", {
	id = 32, item = 3176, group = "attack",
	level = 29, magic_level = 5,
	cooldown = 2,
	aim = "tile", area = areas.wall5,
	element = "earth", effect = "green rings", missile = "poison", leaves = "poison field",
})

rune("Avalanche Rune", {
	id = 115, item = 3161, group = "attack",
	level = 30, magic_level = 4,
	cooldown = 2,
	aim = "tile", area = areas.circle3,
	element = "ice", effect = "ice area", missile = "ice",
	damage = { magic = { 1.2, 2.8 }, plus = { 7, 17 } },
})

rune("Great Fireball Rune", {
	id = 16, item = 3191, group = "attack",
	level = 30, magic_level = 4,
	cooldown = 2,
	aim = "tile", area = areas.circle3,
	element = "fire", effect = "fire area", missile = "fire",
	damage = { magic = { 1.2, 2.8 }, plus = { 7, 17 } },
})

rune("Explosion Rune", {
	id = 18, item = 3200, group = "attack",
	level = 31, magic_level = 6,
	cooldown = 2,
	aim = "tile", area = areas.square1, needs_open_tile = true,
	element = "physical", effect = "explosion", missile = "explosion",
	damage = function(caster)
		return 0, caster.base + caster.magic * 4.8
	end,
})

rune("Fire Wall Rune", {
	id = 28, item = 3190, group = "attack",
	level = 33, magic_level = 6,
	cooldown = 2,
	aim = "tile", area = areas.wall5,
	element = "fire", effect = "burning", missile = "fire", leaves = "fire field",
})

rune("Energy Bomb Rune", {
	id = 55, item = 3149, group = "attack",
	level = 37, magic_level = 10,
	cooldown = 2,
	aim = "tile", area = areas.square1,
	element = "energy", effect = "energy hit", missile = "energy", leaves = "energy field",
})

rune("Energy Wall Rune", {
	id = 33, item = 3166, group = "attack",
	level = 41, magic_level = 9,
	cooldown = 2,
	aim = "tile", area = areas.wall7,
	element = "energy", effect = "energy hit", missile = "energy", leaves = "energy field",
})

rune("Sudden Death Rune", {
	id = 21, item = 3155, group = "attack",
	level = 45, magic_level = 15,
	cooldown = 2,
	aim = "target",
	element = "death", effect = "death area", missile = "sudden death",
	damage = { magic = { 4.605, 7.395 }, plus = { 28, 46 } },
})

local MOST_SUMMONS = 2
local STAFF = 5 -- rank from which no rule about monsters counts

-- Vocation Adjustments Update 2026 (news 8849): healing runes no longer work on
-- other players. TibiaWiki: only on oneself or a summoned creature.
local function oneself_or_summon(cast)
	local master = cast.target:is_monster() and cast.target:master()
	if cast.target ~= cast.player and master ~= cast.player then
		return cast:refuse("Sorry, not possible.")
	end
end

rune("Intense Healing Rune", {
	id = 4, item = 3152, group = "healing",
	level = 15, magic_level = 1,
	cooldown = 1,
	aim = "target", effect = "blue magic", cures = "paralysis",
	heal = { magic = { 3.2, 5.4 }, plus = { 20, 40 } },
	cast = oneself_or_summon,
})

rune("Ultimate Healing Rune", {
	id = 5, item = 3160, group = "healing",
	vocations = { "druid", "knight", "paladin", "sorcerer" }, level = 24, magic_level = 4,
	cooldown = 1,
	aim = "target", effect = "blue magic", cures = "paralysis",
	heal = { magic = { 7.3, 12.4 }, plus = { 42, 90 } },
	cast = oneself_or_summon,
})

rune("Convince Creature Rune", {
	id = 12, item = 3177, group = "support",
	level = 16, magic_level = 5,
	cooldown = 2,
	aim = "target",
	cast = function(cast)
		local player, monster = cast.player, cast.target
		if not monster:is_monster() then
			return cast:refuse("Sorry, not possible.")
		end
		local cost = monster:monster("mana")
		if player:rank() < STAFF then
			if not monster:monster("convinceable") or monster:master() then
				return cast:refuse("Sorry, not possible.")
			elseif #player:summons() >= MOST_SUMMONS then
				return cast:refuse("You cannot control more creatures.")
			elseif player:mana() < cost then
				return cast:refuse("You do not have enough mana.")
			end
		end
		player:pay_mana(math.min(cost, player:mana()))
		player:lead(monster)
		world.effect(player:position(), "blue magic")
		return true
	end,
})

rune("Animate Dead Rune", {
	id = 83, item = 3203, group = "support",
	level = 27, magic_level = 4,
	cooldown = 2,
	aim = "tile",
	cast = function(cast)
		local player, tile = cast.player, world.tile(cast.at)
		local corpse = tile and tile:top_item()
		if not corpse or not corpse:is_corpse() or not corpse:is_movable() then
			return cast:refuse("Sorry, not possible.")
		elseif #player:summons() >= MOST_SUMMONS or player:has_black_skull() then
			return cast:refuse("You cannot control more creatures.")
		elseif not player:summon("Skeleton", cast.at) then
			return cast:refuse("Sorry, not possible.")
		end
		corpse:remove()
		world.effect(cast.at, "blue magic")
		return true
	end,
})

rune("Chameleon Rune", {
	id = 14, item = 3178, group = "support",
	level = 27, magic_level = 4,
	cooldown = 2,
	aim = "tile",
	cast = function(cast)
		local player, item = cast.player, cast.item
		if player:swims() or not item or not item:is_movable() then
			return cast:refuse("Sorry, not possible.")
		end
		player:disguise_as_item(item:type(), 200)
		world.effect(player:position(), "red magic")
		return true
	end,
})

local MOST_REMOVED = 500
-- Bodies of players.
local kept = { [4240] = true, [4241] = true, [4242] = true, [4243] = true, [4246] = true, [4247] = true, [4248] = true }

rune("Disintegrate Rune", {
	id = 78, item = 3197, group = "support",
	level = 21, magic_level = 4,
	cooldown = 2,
	aim = "tile", range = 1, needs_open_tile = false,
	cast = function(cast)
		local tile = world.tile(cast.at)
		for index, item in ipairs(tile and tile:items() or {}) do
			if index > MOST_REMOVED then
				break
			elseif item:is_movable() and not kept[item:type()]
				and (item:unique_id() or 0) == 0 and (item:action_id() or 0) == 0 then
				item:remove()
			end
		end
		world.effect(cast.at, "poff")
		return true
	end,
})

local fields = {}
for _, kind in ipairs({ 105, 2118, 2119, 2120, 2121, 2122, 2123, 2124, 2125, 2126, 2132, 2133, 2134, 2135, 21465 }) do
	fields[kind] = true
end

rune("Destroy Field Rune", {
	id = 30, item = 3148, group = "support",
	level = 17, magic_level = 3,
	cooldown = 2,
	aim = "tile", range = 5, needs_open_tile = false,
	cast = function(cast)
		local tile = world.tile(cast.at)
		if tile and not world.tile(cast.player:position()):is_protected() then
			for _, item in ipairs(tile:items()) do
				if fields[item:type()] then
					item:remove()
					world.effect(cast.at, "poff")
					return true
				end
			end
		end
		return cast:refuse("Sorry, not possible.")
	end,
})

rune("Magic Wall Rune", {
	id = 86, item = 3180, group = "attack",
	level = 32, magic_level = 9,
	cooldown = 2,
	aim = "tile", needs_open_tile = true, needs_free_tile = true,
	missile = "energy", leaves = "magic wall", lasts = { 16, 24 },
})

rune("Wild Growth Rune", {
	id = 94, item = 3156, group = "attack",
	vocations = { "druid" }, level = 27, magic_level = 8,
	cooldown = 2,
	aim = "tile", needs_open_tile = true, needs_free_tile = true,
	missile = "energy", leaves = "wild growth", lasts = 30,
})

rune("Paralyse Rune", {
	id = 54, item = 3165, group = "attack",
	vocations = { "druid" }, level = 54, magic_level = 18, mana = 1400,
	cooldown = 6,
	aim = "target",
	effect = "red magic", slows = { times = 0, lasts = 6 },
	cast = function(cast)
		if not cast:strike() then
			return false
		end
		world.effect(cast.player:position(), "green magic")
	end,
})
