monster("Dworc Venomsniper", {
	health = 80, experience = 35, speed = 76,
	outfit = { look = 216 },
	corpse = 6059,
	illusionable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 216, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "South of Port Hope (Trapwood) on ground level and underground and on Foreigner Quarter of Yalahar.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	distance = 4, flees_below = 15,
	avoids = { "fire", "energy" },

	says = { "Grow truk grrrrr.", "Brak brrretz!", "Prek tars, dekklep zurk." },

	loot = {
		{ 2920, chance = 6 }, -- torch
		{ "gold coin", chance = 75, count = 13 },
		{ "bronze amulet", chance = 0.11 },
		{ 3114, chance = 1, count = 2 }, -- skull
		{ "poison dagger", chance = 1.5 },
		{ "leather armor", chance = 10 },
		{ "poison arrow", chance = 5, count = 3 },
		{ "tribal mask", chance = 0.51 },
		{ "bast skirt", chance = 0.1 },
		{ "seeds", chance = 0.2 },
	},

	resists = { earth = 100, fire = -13, ice = -13, holy = 15, death = -8 },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		-- poison
		{ over_time = { condition = "poison", total = { 20, 40 }, every = 2 }, chance = 15, range = 5, missile = "poison" },
	},

	armor = 3, defense = 10, mitigation = 0.38,
})
