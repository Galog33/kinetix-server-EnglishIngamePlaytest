monster("Rukor Zad", {
	description = "Rukor Zad",
	health = 380, experience = 380, speed = 107,
	outfit = { look = 152, head = 95, body = 95, legs = 95, feet = 95, addons = 3 },
	corpse = 18297,
	reward_boss = true,

	boss = { number = 435, rank = "nemesis" },

	retarget = false,
	avoids = { "fire" },

	says = {
		"I can kill a man in a thousand ways. And that`s only with a spoon!",
		"You shouldn`t have come here!",
		"Haiiii!",
		"You are no match for a master assassin!",
		"I'll teach you the art of death!",
	},

	loot = {
		{ 3031, chance = 93.21, count = 50 }, -- gold coin
		{ 3287, chance = 9.21, count = 14 }, -- throwing star
		{ "plate shield", chance = 8.7 }, -- ASSUMED(15.40): the chance
		{ 7366, chance = 6.2, count = 7 }, -- viper star
		{ "battle shield", chance = 4.4 }, -- ASSUMED(15.40): the chance
		{ 3351, chance = 4.19 }, -- steel helmet
		{ 3409, chance = 1.94 }, -- steel shield
	},

	resists = { physical = 1, energy = 10, earth = 20, fire = 5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 170 } },
		{ element = "physical", damage = { 0, 100 }, chance = 15, range = 7, missile = "throwing star" },
		{ element = "physical", damage = { 0, 100 }, chance = 15, range = 7, missile = "poison arrow" },
		-- poison
		{ over_time = { condition = "poison", total = 8, every = 2 }, chance = 10, range = 7, effect = "poison area", missile = "poison" },
		{ drunk = 5, every = 3, chance = 34, range = 7 },
	},

	armor = 15, defense = 15,
	defenses = {
		{ invisible = 10, chance = 10, effect = "blue magic" },
	},
})
