monster("Corym Vanguard", {
	health = 700, experience = 490, speed = 100,
	outfit = { look = 534, body = 19, legs = 121 },
	corpse = 17454,
	illusionable = true,

	bestiary = {
		number = 918, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Venore Corym Cave, Tiquanda Corym Cave, Corym Black Market, Carlin Corym Cave/Dwarf Mines Diggers Depths Mine, Upper Spike.",
	},

	flees_below = 50, steady = 70,
	avoids = { "fire", "poison" },

	says = { "Gimme! Gimme!" },

	loot = {
		{ "gold coin", count = 120 },
		{ 3607, chance = 20 }, -- cheese
		{ "bola", chance = 10 },
		{ "spike shield", chance = 4.761 },
		{ "ratana", chance = 5 },
		{ "life preserver", chance = 5 },
		{ "cheese cutter", chance = 16.666 },
		{ "cheesy figurine", chance = 3.846 },
		{ "earflap", chance = 11.111 },
		{ "soft cheese", chance = 14.285 },
		{ "rat cheese", chance = 14.285 },
		{ "rat god doll", chance = 0.014 },
		{ "leather harness", chance = 1.612 },
		{ "spiky club", chance = 3.225 },
	},

	resists = { energy = 20, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 140 } },
		{ "corym vanguard wave", damage = { 50, 100 }, chance = 10 },
		{ element = "death", damage = { 40, 70 }, chance = 15, radius = 4, effect = "death area", aim = "target" },
	},

	armor = 29, defense = 20, mitigation = 1.56,
	defenses = {
		{ heals = { 30, 60 }, chance = 10, effect = "blue magic" },
	},
})
