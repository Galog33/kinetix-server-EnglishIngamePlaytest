monster("Charger", {
	health = 1600, experience = 85, speed = 150,
	outfit = { look = 293 },
	race = "venom",
	pushes_creatures = false,

	retarget = { every = 4, chance = 15 },
	events = { "ChargerSpawn" },

	resists = { energy = 50, earth = -15, ice = -15, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 300 } },
		{ element = "energy", damage = { 200, 450 }, chance = 20, range = 4, radius = 2, effect = "energy hit", missile = "energy ball", aim = "target" },
		{ element = "energy", damage = { 200, 350 }, chance = 20, range = 5, effect = "energy hit", missile = "energy" },
		-- energy damage
		{ over_time = { condition = "energy", total = { 400, 800 }, every = 2 }, chance = 15, radius = 5, effect = "blocked hit" },
	},

	armor = 50, defense = 50,
})
