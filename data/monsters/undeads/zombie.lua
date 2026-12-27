monster("Zombie", {
	health = 500, experience = 280, speed = 90,
	outfit = { look = 311 },
	race = "undead",
	corpse = 8961,

	bestiary = {
		number = 512, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Cemetery Quarter, Drefia, Vampire Castle, Treasure Island, Isle of Evil, Upper Spike.",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire" },

	says = {
		"Mst.... klll....",
		"Whrrrr... ssss.... mmm.... grrrrl",
		"Dnnnt... cmmm... clsrrr....",
		"Httt.... hmnnsss...",
	},

	loot = {
		{ "gold coin", chance = 82, count = 65 },
		{ "halberd", chance = 3.75 },
		{ "mace", chance = 7.25 },
		{ "battle hammer", chance = 7 },
		{ "steel helmet", chance = 4.6 },
		{ "brass helmet", chance = 9.4 },
		{ "simple dress", chance = 0.56 },
		{ "mana potion", chance = 0.74 },
		{ 8894, chance = 5.68 }, -- heavily rusted armor
		{ "half-eaten brain", chance = 10 },
	},

	resists = { energy = 100, earth = 100, fire = 50, ["life drain"] = 100, drown = 100, ice = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
		{ element = "mana drain", damage = { 14, 23 }, chance = 10, range = 1 },
		{ element = "life drain", damage = { 15, 24 }, chance = 15, range = 7, effect = "red magic" },
		{ element = "death", damage = { 30, 49 }, chance = 15, range = 1, effect = "small clouds" },
	},

	armor = 20, defense = 15, mitigation = 0.83,
})
