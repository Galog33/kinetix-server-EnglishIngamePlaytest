monster("Mole", {
	health = 200, experience = 100, speed = 80,
	outfit = { look = 1048 },
	corpse = 27646,
	prey = false,

	bestiary = {
		number = 1570, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Warzone 4 and Warzone 6.",
	},

	retarget = { every = 5, chance = 8 },

	loot = {
		{ 3031, chance = 80.2, count = 78 }, -- gold coin
	},

	resists = { physical = 5, energy = 10, earth = 40, fire = -10, holy = -10, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
	},

	armor = 20, defense = 5, mitigation = 1.01,
})
