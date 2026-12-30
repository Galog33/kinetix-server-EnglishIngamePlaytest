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
		{ "worm", chance = 92.31, count = 6 },
		{ "gold coin", chance = 70.9, count = 30 },
		{ 2920, chance = 61.4 }, -- torch
		{ "brass helmet", chance = 23 },
		{ "knife", chance = 15.38 },
		{ "viking helmet", chance = 5.33 },
		{ "scale armor", chance = 3.67 },
		{ "brown piece of cloth", chance = 1 },
		{ 3114, chance = 0.24 }, -- skull
		{ 3052, chance = 0.2 }, -- life ring
		{ "stone skin amulet", chance = 0.029 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 30, earth = 20, ["life drain"] = 100, drown = 100, ice = 10, holy = -25, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 50 } },
	},

	armor = 8, mitigation = 0.68,
	defenses = {
		{ heals = { 5, 15 }, chance = 15, effect = "blue magic" },
	},
})
