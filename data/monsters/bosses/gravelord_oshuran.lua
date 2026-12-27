monster("Gravelord Oshuran", {
	description = "Gravelord Oshuran",
	health = 3100, experience = 2400, speed = 110,
	outfit = { look = 99 },
	race = "undead",
	corpse = 6028,
	reward_boss = true,

	boss = { number = 426, rank = "nemesis" },

	steady = 80,
	avoids = { "fire", "energy" },

	says = { "Your mortality is disgusting!" },

	loot = {
		{ 3031, count = 115 }, -- gold coin
		{ 237, chance = 17.5 }, -- strong mana potion
		{ 3027, chance = 15.96 }, -- black pearl
		{ 3026, chance = 15 }, -- white pearl
		{ 3098, chance = 15.04 }, -- ring of healing
		{ 3567, chance = 0.5 }, -- blue robe
		{ 820, chance = 0.9 }, -- lightning boots
		{ 8076, chance = 0.3 }, -- spellscroll of prophecies
		{ 3059, chance = 4.65 }, -- spellbook
	},

	resists = { energy = 80, earth = 100, fire = 10, ["life drain"] = 100, ice = 35, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ slows = { by = 0.3, lasts = 30 }, chance = 25, range = 7, effect = "red magic" },
		{ element = "life drain", damage = { 180, 300 }, chance = 10, length = 7, effect = "red magic" },
		{ element = "earth", damage = { 100, 350 }, chance = 10, length = 7, effect = "poison hit" },
		{ element = "life drain", damage = { 200, 245 }, chance = 10, range = 1, effect = "red magic" },
	},

	armor = 25, defense = 25,
	defenses = {
		{ heals = { 100, 120 }, every = 3, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Bonebeast", chance = 10, most = 3 },
	},
})
