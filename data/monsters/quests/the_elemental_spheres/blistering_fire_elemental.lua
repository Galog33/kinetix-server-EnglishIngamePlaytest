monster("Blistering Fire Elemental", {
	health = 1500, experience = 1300, speed = 115,
	outfit = { look = 242 },
	race = "fire",
	corpse = 8136,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 80, random = 20 },
	avoids = { "energy", "poison" },

	shouts = { "FCHHHRRR" },

	loot = {
		{ "small ruby", chance = 3.2, count = 3 },
		{ "gold coin", chance = 12.5, count = 65 },
		{ "gold coin", chance = 12.5, count = 60 },
		{ "glimmering soil", chance = 2.5 },
		{ "wand of draconia", chance = 1.25 },
	},

	resists = { physical = 25, energy = 20, earth = 50, fire = 100, ice = -15, holy = 100, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "fire", damage = { 65, 510 }, every = 1, chance = 11, length = 7, effect = "fire area" },
		-- fire
		{ over_time = { condition = "fire", total = { 50, 200 }, every = 1 }, every = 1, chance = 12, radius = 6, effect = "fire area" },
		{ leaves = "fire field", every = 1, chance = 15, range = 7, radius = 3, missile = "fire", aim = "target" },
	},

	armor = 20, defense = 20,
})
