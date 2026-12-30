-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spells that make items: ammunition, a wand and runes.

local BLANK, SPEAR = 3147, 3277

spell("Arrow Call", {
	id = 176, words = "exevo infir con", vocations = { "paladin" },
	level = 1, mana = 30, soul = 1, cooldown = 2, effect = "blue magic",
	makes = { item = 21470, count = 30 },
})

spell("Conjure Arrow", {
	id = 51, words = "exevo con", vocations = { "paladin" },
	level = 13, mana = 100, soul = 1, cooldown = 2, effect = "blue magic",
	makes = { item = 3447, count = 10 },
})

spell("Conjure Explosive Arrow", {
	id = 49, words = "exevo con flam", vocations = { "paladin" },
	level = 25, mana = 290, soul = 3, cooldown = 2, effect = "blue magic",
	makes = { item = 3449, count = 8 },
})

spell("Conjure Wand of Darkness", {
	id = 92, words = "exevo gran mort", vocations = { "master sorcerer" },
	level = 41, mana = 250, premium = true, cooldown = 1800, effect = "blue magic",
	makes = { item = 25760, count = 1 },
})

spell("Enchant Spear", {
	id = 110, words = "exeta con", vocations = { "paladin" },
	level = 45, mana = 350, soul = 3, premium = true, cooldown = 2, effect = "green magic",
	makes = { item = 7367, count = 1, from = SPEAR },
})

------------------------------------------------------------------------ runes

spell("Animate Dead Rune", {
	id = 83, words = "adana mort", vocations = { "druid", "sorcerer" },
	level = 27, mana = 600, soul = 5, premium = true, cooldown = 2,
	makes = { item = 3203, count = 1, from = BLANK },
})

spell("Avalanche Rune", {
	id = 115, words = "adori mas frigo", vocations = { "druid" },
	level = 30, mana = 530, soul = 3, cooldown = 2,
	makes = { item = 3161, count = 4, from = BLANK },
})

spell("Chameleon Rune", {
	id = 14, words = "adevo ina", vocations = { "druid" },
	level = 27, mana = 600, soul = 2, cooldown = 2,
	makes = { item = 3178, count = 1, from = BLANK },
})

spell("Convince Creature Rune", {
	id = 12, words = "adeta sio", vocations = { "druid" },
	level = 16, mana = 200, soul = 3, cooldown = 2,
	makes = { item = 3177, count = 1, from = BLANK },
})

spell("Cure Poison Rune", {
	id = 31, words = "adana pox", vocations = { "druid" },
	level = 15, mana = 200, soul = 1, cooldown = 2,
	makes = { item = 3153, count = 1, from = BLANK },
})

spell("Destroy Field Rune", {
	id = 30, words = "adito grav", vocations = { "druid", "monk", "paladin", "sorcerer" },
	level = 17, mana = 120, soul = 2, cooldown = 2,
	makes = { item = 3148, count = 3, from = BLANK },
})

spell("Disintegrate Rune", {
	id = 78, words = "adito tera", vocations = { "druid", "monk", "paladin", "sorcerer" },
	level = 21, mana = 200, soul = 3, premium = true, cooldown = 2,
	makes = { item = 3197, count = 3, from = BLANK },
})

spell("Energy Bomb Rune", {
	id = 55, words = "adevo mas vis", vocations = { "sorcerer" },
	level = 37, mana = 880, soul = 5, premium = true, cooldown = 2,
	makes = { item = 3149, count = 2, from = BLANK },
})

spell("Energy Field Rune", {
	id = 27, words = "adevo grav vis", vocations = { "druid", "sorcerer" },
	level = 18, mana = 320, soul = 2, cooldown = 2,
	makes = { item = 3164, count = 3, from = BLANK },
})

spell("Energy Wall Rune", {
	id = 33, words = "adevo mas grav vis", vocations = { "druid", "sorcerer" },
	level = 41, mana = 1000, soul = 5, cooldown = 2,
	makes = { item = 3166, count = 4, from = BLANK },
})

spell("Explosion Rune", {
	id = 18, words = "adevo mas hur", vocations = { "druid", "sorcerer" },
	level = 31, mana = 570, soul = 4, cooldown = 2,
	makes = { item = 3200, count = 6, from = BLANK },
})

spell("Fire Bomb Rune", {
	id = 17, words = "adevo mas flam", vocations = { "druid", "sorcerer" },
	level = 27, mana = 600, soul = 4, cooldown = 2,
	makes = { item = 3192, count = 2, from = BLANK },
})

spell("Fire Field Rune", {
	id = 25, words = "adevo grav flam", vocations = { "druid", "sorcerer" },
	level = 15, mana = 240, soul = 1, cooldown = 2,
	makes = { item = 3188, count = 3, from = BLANK },
})

spell("Fire Wall Rune", {
	id = 28, words = "adevo mas grav flam", vocations = { "druid", "sorcerer" },
	level = 33, mana = 780, soul = 4, cooldown = 2,
	makes = { item = 3190, count = 4, from = BLANK },
})

spell("Fireball Rune", {
	id = 15, words = "adori flam", vocations = { "sorcerer" },
	level = 27, mana = 460, soul = 3, premium = true, cooldown = 2,
	makes = { item = 3189, count = 5, from = BLANK },
})

spell("Great Fireball Rune", {
	id = 16, words = "adori mas flam", vocations = { "sorcerer" },
	level = 30, mana = 530, soul = 3, cooldown = 2,
	makes = { item = 3191, count = 4, from = BLANK },
})

spell("Heavy Magic Missile Rune", {
	id = 8, words = "adori vis", vocations = { "druid", "sorcerer" },
	level = 25, mana = 350, soul = 2, cooldown = 2,
	makes = { item = 3198, count = 10, from = BLANK },
})

spell("Holy Missile Rune", {
	id = 130, words = "adori san", vocations = { "paladin" },
	level = 27, mana = 300, soul = 3, premium = true, cooldown = 2,
	makes = { item = 3182, count = 5, from = BLANK },
})

spell("Icicle Rune", {
	id = 114, words = "adori frigo", vocations = { "druid" },
	level = 28, mana = 460, soul = 3, premium = true, cooldown = 2,
	makes = { item = 3158, count = 5, from = BLANK },
})

spell("Intense Healing Rune", {
	id = 4, words = "adura gran", vocations = { "druid" },
	level = 15, mana = 120, soul = 2, cooldown = 2,
	makes = { item = 3152, count = 1, from = BLANK },
})

spell("Light Magic Missile Rune", {
	id = 7, words = "adori min vis", vocations = { "druid", "sorcerer" },
	level = 15, mana = 120, soul = 1, cooldown = 2,
	makes = { item = 3174, count = 10, from = BLANK },
})

spell("Magic Wall Rune", {
	id = 86, words = "adevo grav tera", vocations = { "sorcerer" },
	level = 32, mana = 750, soul = 5, premium = true, cooldown = 2,
	makes = { item = 3180, count = 3, from = BLANK },
})

spell("Paralyse Rune", {
	id = 54, words = "adana ani", vocations = { "druid" },
	level = 54, mana = 1400, soul = 3, premium = true, cooldown = 2,
	makes = { item = 3165, count = 1, from = BLANK },
})

spell("Poison Bomb Rune", {
	id = 91, words = "adevo mas pox", vocations = { "druid" },
	level = 25, mana = 520, soul = 2, premium = true, cooldown = 2,
	makes = { item = 3173, count = 2, from = BLANK },
})

spell("Poison Field Rune", {
	id = 26, words = "adevo grav pox", vocations = { "druid", "sorcerer" },
	level = 14, mana = 200, soul = 1, cooldown = 2,
	makes = { item = 3172, count = 3, from = BLANK },
})

spell("Poison Wall Rune", {
	id = 32, words = "adevo mas grav pox", vocations = { "druid", "sorcerer" },
	level = 29, mana = 640, soul = 3, cooldown = 2,
	makes = { item = 3176, count = 4, from = BLANK },
})

spell("Practise Magic Missile Rune", {
	id = 168, words = "adori dis min vis", vocations = { "none" },
	level = 1, mana = 5, cooldown = 2,
	makes = { item = 17512, count = 10, from = BLANK },
})

spell("Soulfire Rune", {
	id = 50, words = "adevo res flam", vocations = { "druid", "sorcerer" },
	level = 27, mana = 420, soul = 3, premium = true, cooldown = 2,
	makes = { item = 3195, count = 3, from = BLANK },
})

spell("Stalagmite Rune", {
	id = 77, words = "adori tera", vocations = { "druid", "sorcerer" },
	level = 24, mana = 350, soul = 2, cooldown = 2,
	makes = { item = 3179, count = 10, from = BLANK },
})

spell("Stone Shower Rune", {
	id = 116, words = "adori mas tera", vocations = { "druid" },
	level = 28, mana = 430, soul = 3, premium = true, cooldown = 2,
	makes = { item = 3175, count = 4, from = BLANK },
})

spell("Sudden Death Rune", {
	id = 21, words = "adori gran mort", vocations = { "sorcerer" },
	level = 45, mana = 985, soul = 5, cooldown = 2,
	makes = { item = 3155, count = 3, from = BLANK },
})

spell("Thunderstorm Rune", {
	id = 117, words = "adori mas vis", vocations = { "sorcerer" },
	level = 28, mana = 430, soul = 3, premium = true, cooldown = 2,
	makes = { item = 3202, count = 4, from = BLANK },
})

spell("Ultimate Healing Rune", {
	id = 5, words = "adura vita", vocations = { "druid" },
	level = 24, mana = 400, soul = 3, cooldown = 2,
	makes = { item = 3160, count = 1, from = BLANK },
})

spell("Wild Growth Rune", {
	id = 94, words = "adevo grav vita", vocations = { "elder druid" },
	level = 27, mana = 600, soul = 5, premium = true, cooldown = 2,
	makes = { item = 3156, count = 2, from = BLANK },
})
