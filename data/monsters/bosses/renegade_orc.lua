monster("Renegade Orc", {
	health = 450, experience = 270, speed = 110,
	outfit = { look = 59 },
	corpse = 6001,
	reward_boss = true,

	avoids = { "fire", "energy", "poison" },
	events = { "RenegadeOrcDeath" },

	says = { "Harga puchak muhmak!" },

	loot = {
		{ 3578, chance = 30 }, -- fish
		{ 3031, chance = 28, count = 35 }, -- gold coin
		{ 11479, chance = 19 }, -- orc leather
		{ 3410, chance = 10 }, -- plate shield
		{ 3298, chance = 9.85, count = 4 }, -- throwing knife
		{ 3725, chance = 9.65 }, -- brown mushroom
		{ 3091, chance = 3.92 }, -- sword ring
		{ 3285, chance = 2.8 }, -- longsword
		{ 7378, chance = 2.6 }, -- royal spear
		{ 3307, chance = 2.1 }, -- scimitar
		{ 10196, chance = 0.89 }, -- orc tooth
		{ 3301, chance = 0.83 }, -- broadsword
		{ 266, chance = 0.55 }, -- health potion
		{ 3557, chance = 0.42 }, -- plate legs
		{ 3369, chance = 0.16 }, -- warrior helmet
	},

	resists = { energy = 20, earth = -10, fire = 100, holy = 20, death = -2 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
		{ element = "physical", damage = { 0, 50 }, chance = 20, range = 7, missile = "throwing knife" },
	},

	armor = 25, defense = 25,
})
