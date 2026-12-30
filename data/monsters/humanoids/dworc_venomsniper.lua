monster("Dworc Venomsniper", {
	health = 80, experience = 35, speed = 76,
	outfit = { look = 216 },
	corpse = 6059,
	pushes_items = false, illusionable = true, pushable = true, pushes_creatures = false,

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
		{ "gold coin", chance = 75, count = 13 },
		{ "leather armor", chance = 10 },
		{ "throwing knife", chance = 7.96, count = 2 },
		{ 2920, chance = 6 }, -- torch
		{ "poison arrow", chance = 5, count = 3 },
		{ "poison dagger", chance = 1.5 },
		{ 3114, chance = 1, count = 2 }, -- skull
		{ "tribal mask", chance = 0.51 },
		{ "seeds", chance = 0.2 },
		{ "bronze amulet", chance = 0.11 },
		{ "bast skirt", chance = 0.1 },
	},

	resists = { earth = 100, fire = -13, ice = -13, holy = 15, death = -8 },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		-- poison
		{ over_time = { condition = "poison", total = { 20, 40 }, every = 2 }, chance = 15, range = 5, missile = "poison" },
	},

	armor = 3, defense = 10, mitigation = 0.6,
})
