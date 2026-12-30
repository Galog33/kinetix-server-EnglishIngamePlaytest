monster("Ice Golem", {
	health = 385, experience = 295, speed = 95,
	outfit = { look = 261 },
	race = "undead",
	corpse = 7282,
	pushes_creatures = false,

	bestiary = {
		number = 326, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Formorgar Glacier, Formorgar Mines, Nibelor Ice Cave, Ice Witch Temple, Deeper Banuta, Crystal Caves, Chyllfroest.",
	},

	retarget = { every = 2, chance = 5 },
	prefers = { nearest = 100 },
	steady = 50,
	avoids = { "energy", "poison" },

	says = { "Chrrr.", "Crrrrk.", "Gnarr." },

	loot = {
		{ "black pearl", chance = 1.5 },
		{ "small diamond", chance = 0.75 },
		{ "small sapphire", chance = 0.578 },
		{ "gold coin", count = 111 },
		{ "ice rapier", chance = 0.35 },
		{ "strange helmet", chance = 0.35 },
		{ "shard", chance = 0.2 },
		{ 7441, chance = 5 }, -- ice cube
		{ "crystal sword", chance = 0.6 },
		{ "strong health potion", chance = 2.5 },
		{ "strong mana potion", chance = 3 },
		{ "glacier mask", chance = 0.2 },
		{ "frosty heart", chance = 14.5 },
	},

	resists = { physical = 20, energy = -20, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 220 } },
		{ slows = { by = 0.8, lasts = 20 }, every = 1, chance = 13, length = 8, effect = "energy hit" },
		{ element = "ice", damage = { 50, 85 }, every = 1, chance = 15, range = 7, effect = "ice attack", missile = "small ice" },
		{ "ice golem skill reducer", chance = 10 },
	},

	armor = 47, defense = 26, mitigation = 1.09,
})
