monster("Shaburak Demon", {
	health = 1500, experience = 1150, speed = 115,
	outfit = { look = 417 },
	race = "fire",
	corpse = 12658,
	prey = false,

	bestiary = {
		number = 724, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Demonwar Crypt.",
	},

	steady = 80,
	avoids = { "poison" },

	shouts = { "GREEN IS MEAN!", "WE RULE!", "POWER TO THE SHABURAK!", "DEATH TO THE ASKARAK!" },

	loot = {
		{ "piggy bank", chance = 1.03 },
		{ "small ruby", chance = 4.761, count = 5 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 50 },
		{ 3051, chance = 1.052 }, -- energy ring
		{ "wand of inferno", chance = 0.564 },
		{ "brown mushroom", chance = 3.846 },
		{ "magic sulphur", chance = 0.081 },
		{ "royal spear", chance = 10, count = 6 },
		{ "bullseye potion", chance = 0.628 },
		{ "strong health potion", chance = 4.761 },
		{ "strong mana potion", chance = 5 },
		{ "magma legs", chance = 0.155 },
	},

	resists = { energy = 60, earth = -25, fire = 100, ice = 60, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 113 } },
		{ element = "fire", damage = { 20, 60 }, chance = 20, range = 7, radius = 6, effect = "fire attack", missile = "fire" },
		{ "shaburak wave", damage = { 70, 140 }, chance = 15 },
		{ element = "fire", damage = { 130, 170 }, chance = 10, length = 4, effect = "fire attack" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 10, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 35, defense = 15, mitigation = 1.65,
	defenses = {
		{ heals = { 100, 150 }, chance = 5, effect = "blue magic" },
	},
})
