monster("Undead Prospector", {
	health = 100, experience = 85, speed = 72,
	outfit = { look = 18 },
	corpse = 5976,
	mana = 440, summonable = true, illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 595, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "West of Edron, in a some Lost Mines.",
	},

	retarget = false,
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	says = { "Our mine... leave us alone.", "Turn back...", "These mine is ours... you shall not pass." },

	loot = {
		{ 2920, chance = 46.15 }, -- torch
		{ "gold coin", chance = 53.85, count = 30 },
		{ 3052, chance = 0.2 }, -- life ring
		{ 3114, chance = 0.24 }, -- skull
		{ "knife", chance = 15.38 },
		{ "brass helmet", chance = 23 },
		{ "viking helmet", chance = 1 },
		{ "scale armor", chance = 1 },
		{ "worm", chance = 92.31, count = 6 },
		{ "brown piece of cloth", chance = 1 },
	},

	resists = { energy = 30, earth = 20, ["life drain"] = 100, drown = 100, ice = 10, holy = -25, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 50 } },
	},

	armor = 8, mitigation = 0.43,
	defenses = {
		{ heals = { 5, 15 }, chance = 15, effect = "blue magic" },
	},
})
