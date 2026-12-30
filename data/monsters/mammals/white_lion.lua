monster("White Lion", {
	health = 2700, experience = 2300, speed = 110,
	outfit = { look = 1290 },
	corpse = 34245,
	pushes_creatures = false,

	bestiary = {
		number = 1967, class = "mammal", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Lion Sanctum.",
	},

	retarget = { every = 2, chance = 15 },
	prefers = {},
	flees_below = 5,

	says = { "Groarrr!", "Roarrr!", "Growl!" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "great spirit potion", chance = 24.2, count = 2 },
		{ "lion's mane", chance = 19, count = 2 },
		{ "axe", chance = 15.1 },
		{ "terra boots", chance = 14.8 },
		{ "leather boots", chance = 14.6 },
		{ "twin hooks", chance = 12.7 },
		{ "green crystal shard", chance = 5 },
		{ "cyan crystal fragment", chance = 4.41 },
		{ "war hammer", chance = 3.49 },
		{ "yellow gem", chance = 2.76 },
		{ "green crystal fragment", chance = 1.5 },
		{ "combat knife", chance = 1.5 },
	},

	resists = { earth = 30, fire = 25, ice = -20, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, chance = 0 },
		{ element = "holy", damage = { 300, 400 }, chance = 0, range = 1, effect = "holy area" },
		{ element = "holy", damage = { 250, 350 }, chance = 0, range = 1, radius = 2, effect = "holy area" },
		{ element = "physical", damage = { 250, 350 }, range = 1, radius = 2, effect = "explosion" },
	},

	armor = 38, defense = 40, mitigation = 1.44,
	defenses = {
		{ heals = { 100, 150 }, chance = 15, effect = "blue magic" },
	},
})
