monster("Burster Spectre", {
	health = 6500, experience = 6000, speed = 200,
	outfit = { look = 1122, head = 9, body = 10, legs = 86, feet = 79 },
	corpse = 30163,

	bestiary = {
		number = 1726, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Haunted Tomb west of Darashia, Buried Cathedral.",
	},

	retarget = false,
	avoids = { "fire" },

	says = { "We came tooo thiiiiss wooorld to... get youuu!" },

	loot = {
		{ "platinum coin", count = 7 },
		{ "great spirit potion", count = 3 },
		{ "protection amulet", chance = 15 },
		{ "life crystal", chance = 12.05 },
		{ "silver amulet", chance = 15 },
		{ "wand of voodoo", chance = 11.05 },
		{ "wand of cosmic energy", chance = 11.8 },
		{ "dragon necklace", chance = 16.6 },
		{ "stone skin amulet", chance = 8.86 },
		{ 30082, chance = 15.6 }, -- blue ectoplasm
		{ "glacier amulet", chance = 16.89 },
		{ "orb", chance = 18.98 },
		{ "hailstorm rod", chance = 17.55 },
		{ "elven amulet", chance = 1.8 },
		{ "garlic necklace", chance = 2.64 },
		{ "platinum amulet", chance = 2.6 },
		{ "mind stone", chance = 1.8 },
		{ "glacial rod", chance = 0.52 },
		{ "shockwave amulet", chance = 0.62 },
		{ "strange symbol", chance = 0.72 },
		{ "hexagonal ruby", chance = 0.48 },
	},

	resists = { physical = 100, fire = -20, ice = 70 },
	reflects = { ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "ice", damage = { 250, 400 }, every = 2.7, chance = 25, range = 5, radius = 1, effect = "ice area", aim = "target" }, --ice box
		{ element = "ice", damage = { 300, 400 }, every = 3.5, chance = 25, range = 5, radius = 5, effect = "ice area", missile = "ice", aim = "target" }, --ava
		{ element = "ice", damage = { 300, 400 }, every = 3.9, chance = 20, range = 5, effect = "ice attack", missile = "ice" }, -- icicle
		{ element = "ice", damage = { 300, 450 }, every = 4.4, chance = 27, length = 4, spread = 2, effect = "ice attack" }, -- wave
		{ element = "life drain", damage = { 300, 400 }, every = 5.5, chance = 47, radius = 3, effect = "blue spark" }, -- life drain bomb
	},

	armor = 70, defense = 70, mitigation = 2.11,
	defenses = {
		{ heals = { 150, 200 }, chance = 30, effect = "blue magic" },
	},
})
