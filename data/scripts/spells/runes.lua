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
