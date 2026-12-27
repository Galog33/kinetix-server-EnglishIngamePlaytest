monster("Demon Goblin", {
	health = 50, experience = 25, speed = 75,
	outfit = { look = 35 },
	corpse = 5995,

	prefers = { nearest = 100 },
	flees_below = 15, steady = 40,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "small stone", chance = 15.29, count = 3 },
		{ "gold coin", chance = 50.32, count = 9 },
		{ 3115, chance = 1.13 }, -- bone
		{ "mouldy cheese", chance = 1 },
		{ "dagger", chance = 1.8 },
		{ "short sword", chance = 8.87 },
		{ "bone club", chance = 4.9 },
		{ "leather helmet", chance = 1.94 },
		{ "leather armor", chance = 2.51 },
		{ "small axe", chance = 9.7 },
		{ 3578, chance = 12.75 }, -- fish
		{ "goblin ear", chance = 0.91 },
	},

	resists = { energy = 20, earth = -12, holy = 1, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 10 } },
		{ element = "physical", damage = { 0, 25 }, chance = 10, range = 7, missile = "small stone" },
	},

	armor = 10, defense = 10,
})
