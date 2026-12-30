monster("Ice Dragon", {
	health = 2500, experience = 2300, speed = 106,
	outfit = { look = 947, body = 9 },
	race = "undead",
	corpse = 25185,
	prey = false,

	bestiary = {
		number = 1380, class = "dragon", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "The First Dragon's Lair.",
	},

	retarget = { every = 2, chance = 5 },
	flees_below = 300,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, chance = 96.85, count = 216 }, -- gold coin
		{ 3583, chance = 80.02 }, -- dragon ham
		{ 24937, chance = 18.68 }, -- dragon blood
		{ 24938, chance = 11.4 }, -- dragon tongue
		{ 762, chance = 8.14, count = 10 }, -- shiver arrow
		{ 3051, chance = 4.54 }, -- energy ring
		{ 7441, chance = 4.26 }, -- ice cube
		{ 3029, chance = 4.16 }, -- small sapphire
		{ 238, chance = 3.64, count = 2 }, -- great mana potion
		{ 2903, chance = 3.06 }, -- golden mug
		{ 3067, chance = 2.2 }, -- hailstorm rod
		{ 7290, chance = 1.09 }, -- shard
		{ 829, chance = 1.07 }, -- glacier mask
		{ 815, chance = 0.54 }, -- glacier amulet
		{ 3061, chance = 0.54 }, -- life crystal
		{ 3386, chance = 0.33 }, -- dragon scale mail
	},

	resists = { physical = -5, earth = 50, fire = -30, ["life drain"] = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 78, attack = 50 },
		{ hastens = { by = 0, lasts = 20 }, chance = 18, range = 7, radius = 4, effect = "ice tornado", aim = "target" },
		{ element = "ice", damage = { 50, 120 }, chance = 15, range = 7, radius = 3, effect = "ice tornado" },
		{ hastens = { by = 0, lasts = 20 }, chance = 12, length = 7, spread = 3, effect = "ice attack" },
		{ element = "life drain", damage = { 150, 380 }, chance = 12, length = 8, spread = 3, effect = "poff" },
	},

	armor = 41, defense = 35, mitigation = 1.78,
	defenses = {
		{ heals = { 150, 200 }, chance = 16, effect = "blue magic" },
	},
})
