monster("Filth Toad", {
	health = 185, experience = 90, speed = 105,
	outfit = { look = 222 },
	corpse = 6077,
	pushes_items = false, illusionable = true, pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 735, class = "amphibic", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Tiquanda, around Lake Equivocolao.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Rybbit!", "Rybbit! Rybbit!" },

	loot = {
		{ "gold coin", chance = 75, count = 21 },
		{ 3578, chance = 22, count = 2 }, -- fish
		{ "poisonous slime", chance = 3 },
		{ "mace", chance = 2 },
		{ "two handed sword", chance = 0.5 },
	},

	resists = { earth = 20, fire = -10, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 55 }, over_time = { condition = "poison", total = 20, every = 4 }, effect = "blood" },
		{ element = "physical", damage = { 8, 34 }, chance = 20, range = 7, effect = "green rings", missile = "poison" },
	},

	armor = 6, defense = 15, mitigation = 0.64,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
