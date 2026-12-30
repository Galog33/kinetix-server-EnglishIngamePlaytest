-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Lizard Templar.
monster("High Templar Cobrass", {
	description = "High Templar Cobrass",
	health = 410, experience = 515, speed = 87,
	outfit = { look = 113 },
	corpse = 4239,
	prey = false,

	boss = { number = 429, rank = "nemesis" },

	avoids = { "fire", "energy", "poison" },

	says = {
		"Hissss!",
	},

	loot = {
		{ "gold coin", chance = 80, count = 100 }, -- ASSUMED(15.40): the chance
		{ "plate armor", chance = 5.1 }, -- ASSUMED(15.40): the chance
		{ "steel helmet", chance = 4 }, -- ASSUMED(15.40): the chance
		{ "lizard leather", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "vase", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "lizard scale", chance = 0.99 }, -- ASSUMED(15.40): the chance
		{ "salamander shield", chance = 0.61 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 20, earth = 100, fire = -10, ice = 1 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
	},

	armor = 26, defense = 26, mitigation = 0.8,
	defenses = {
		{ heals = { 20, 30 }, chance = 15, effect = "blue magic" },
	},
})
