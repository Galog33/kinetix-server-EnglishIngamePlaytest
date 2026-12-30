-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Wereboar.
monster("Owin", {
	description = "Owin",
	health = 9600, experience = 5000, speed = 150,
	outfit = { look = 721 },
	corpse = 22066,
	prey = false,

	boss = { number = 1156, rank = "archfoe" },

	avoids = { "fire", "energy" },

	loot = {
		{ 3035, chance = 100, count = 7 }, -- platinum coin. ASSUMED(15.40): the chance
		{ 3031, chance = 97, count = 117 }, -- gold coin. ASSUMED(15.40): the chance
		{ 22054, chance = 30 }, -- wereboar tusks. ASSUMED(15.40): the chance
		{ 22053, chance = 30 }, -- wereboar hooves. ASSUMED(15.40): the chance
		{ 3725, chance = 14, count = 2 }, -- brown mushroom. ASSUMED(15.40): the chance
		{ 236, chance = 10, count = 5 }, -- strong health potion. ASSUMED(15.40): the chance
		{ 7643, chance = 8, count = 2 }, -- ultimate health potion. ASSUMED(15.40): the chance
		{ 22083, chance = 5 }, -- moonlight crystals. ASSUMED(15.40): the chance
		{ 22087, chance = 4 }, -- wereboar loincloth. ASSUMED(15.40): the chance
		{ 22060, chance = 2 }, -- werewolf amulet. ASSUMED(15.40): the chance
		{ 7439, chance = 2 }, -- berserk potion. ASSUMED(15.40): the chance
		{ 3081, chance = 1.2 }, -- stone skin amulet. ASSUMED(15.40): the chance
		{ 7432, chance = 1 }, -- furry club. ASSUMED(15.40): the chance
		{ 22085, chance = 0.6 }, -- fur armor. ASSUMED(15.40): the chance
		{ 22102, chance = 0.6 }, -- wereboar trophy. ASSUMED(15.40): the chance
	},

	resists = { energy = 20, earth = 20, ice = 10, holy = -5, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ "melee", damage = { 0, 300 } },
		{ hastens = { by = 0, lasts = 10 }, every = 4, chance = 20, radius = 7, effect = "poff", aim = "target" },
	},

	armor = 32, defense = 32, mitigation = 1.22,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},
})
