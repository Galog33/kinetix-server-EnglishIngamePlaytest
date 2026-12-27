monster("Dworc Fleshhunter", {
	health = 85, experience = 40, speed = 74,
	outfit = { look = 215 },
	corpse = 6058,
	illusionable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 215, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "South of Port Hope (Trapwood) on ground level and underground.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8,
	avoids = { "fire", "energy" },

	says = { "Grow truk grrrrr.", "Brak brrretz!", "Prek tars, dekklep zurk." },

	loot = {
		{ 2920, chance = 4.75 }, -- torch
		{ "gold coin", chance = 69, count = 13 },
		{ 3114, chance = 3.3, count = 3 }, -- skull
		{ "poison dagger", chance = 2.25 },
		{ "bone shield", chance = 1 },
		{ "cleaver", chance = 9.75 },
		{ "ripper lance", chance = 0.09 },
		{ "hunting spear", chance = 2 },
		{ "tribal mask", chance = 0.5 },
	},

	resists = { earth = 100, fire = -8, ice = -10, death = -13 },

	attacks = {
		{ "melee", damage = { 0, 25 }, over_time = { condition = "poison", total = 20, every = 4 } },
		{ element = "physical", damage = { 0, 15 }, chance = 10, range = 7, missile = "throwing knife" },
	},

	armor = 3, defense = 10, mitigation = 0.2,
})
