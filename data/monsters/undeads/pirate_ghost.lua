monster("Pirate Ghost", {
	health = 275, experience = 250, speed = 105,
	outfit = { look = 196 },
	race = "undead",
	corpse = 5565,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 257, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Drefia, Goroma, Nargor Undead Cave, hidden caves under Treasure Island, single spawn at Liberty Bay ruins, Chyllfroest (unreachable).",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = {
		"Yooh Ho Hooh Ho!",
		"Hell is waiting for You!",
		"It's alive!",
		"The curse! Aww the curse!",
		"You will not get my treasure.",
	},

	loot = {
		{ 2817, chance = 0.91 }, -- blank parchment
		{ "gold coin", chance = 48, count = 67 },
		{ 3049, chance = 0.65 }, -- stealth ring
		{ "spike sword", chance = 0.13 },
		{ "red robe", chance = 0.13 },
		{ "tattered piece of robe", chance = 4.3 },
	},

	resists = { physical = 100, earth = 100, ["life drain"] = 100, holy = -25, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 100 }, over_time = { condition = "poison", total = 40, every = 4 } },
		{ element = "life drain", damage = { 40, 80 }, chance = 15, radius = 1, effect = "red magic" },
		{ element = "death", damage = { 50, 65 }, chance = 10, range = 7, radius = 3, effect = "red sound", aim = "target" },
	},

	armor = 30, mitigation = 0.78,
	defenses = {
		{ heals = { 40, 70 }, chance = 5, effect = "blue magic" },
	},
})
