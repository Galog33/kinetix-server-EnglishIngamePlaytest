-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Hive Overseer.
monster("The Mean Masher", {
	description = "The Mean Masher",
	health = 8000, experience = 6000, speed = 115,
	outfit = { look = 458 },
	race = "venom",
	corpse = 13937,
	prey = false,

	boss = { number = 1127, rank = "nemesis" },

	distance = 4,

	loot = {
		{ "platinum coin", chance = 86, count = 6 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80, count = 69 }, -- ASSUMED(15.40): the chance
		{ "compound eye", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.4 }, -- ASSUMED(15.40): the chance
		{ "hive scythe", chance = 0.7 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 30, energy = 30, earth = 100, fire = 50, ice = 5, holy = 10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 461 } },
		{ element = "earth", damage = { 61, 82 }, chance = 20, radius = 4, effect = "poison area" },
		-- poison,
		{ over_time = { condition = "poison", total = { 600, 1000 }, every = 2 }, chance = 20, radius = 4, effect = "green rings" },
	},

	armor = 57, defense = 57, mitigation = 3.82,
	defenses = {
		{ heals = { 50, 100 }, chance = 50, effect = "blue magic" },
		{ heals = { 500, 700 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Spidris Elite", every = 2, chance = 20, most = 2 },
	},
})
