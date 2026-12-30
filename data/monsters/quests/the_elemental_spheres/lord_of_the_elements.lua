monster("Lord of the Elements", {
	description = "Lord of the Elements",
	health = 8000, experience = 8000, speed = 185,
	outfit = { look = 243 },
	race = "undead",
	corpse = 8181,
	light = { level = 5, color = 212 },
	reward_boss = true,

	boss = { number = 454, rank = "archfoe" },

	retarget = { every = 5, chance = 10 },
	avoids = { "fire" },

	shouts = { "WHO DARES CALLING ME?", "I'LL FREEZE YOU THEN I CRUSH YOU!" },

	loot = {
		{ "platinum coin", chance = 50, count = 9 },
		{ "gold ingot", chance = 25 },
		{ "small ruby", chance = 11.111, count = 4 },
		{ "small emerald", chance = 11.111, count = 4 },
		{ "small amethyst", chance = 11.111, count = 3 },
		{ "small sapphire", chance = 7.142, count = 4 },
		{ "earthborn titan armor", chance = 2.063 },
		{ "jade conical hat", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "oceanborn leviathan armor", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "fireborn giant armor", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, energy = 30, earth = 45, fire = 30, drown = 100, ice = 30, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 690 } },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 100, 195 }, every = 1, chance = 25, effect = "blue magic" },
		{ becomes = { monster = "Energy Overlord", lasts = 3 }, every = 1.5, chance = 40, effect = "blue magic" },
		{ becomes = { monster = "Fire Overlord", lasts = 3 }, every = 1.5, chance = 40, effect = "blue magic" },
		{ becomes = { monster = "Earth Overlord", lasts = 3 }, every = 1.5, chance = 40, effect = "blue magic" },
		{ becomes = { monster = "Ice Overlord", lasts = 3 }, every = 1.5, chance = 40, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Blistering Fire Elemental", every = 4, chance = 50, most = 1 },
		{ "Jagged Earth Elemental", every = 4, chance = 50, most = 1 },
		{ "Roaring Water Elemental", every = 4, chance = 50, most = 1 },
		{ "Overcharged Energy Elemental", every = 4, chance = 50, most = 1 },
	},
})
