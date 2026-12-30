monster("Bonebeast", {
	health = 515, experience = 580, speed = 109,
	outfit = { look = 101 },
	race = "undead",
	corpse = 6030,

	bestiary = {
		number = 101, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Old Fortress, Ankrahmun Tombs, Helheim, Ramoa, Lich Hell, beneath Fenrock, Deeper Banuta, Vengoth Castle, Vandura Mountain, Robson's Isle, Middle Spike, Lion's Rock, Mother of Scarabs Lair, Caverna Exanima.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Knooorrrrr!", "Cccchhhhhhhhh!" },

	loot = {
		{ 3115, chance = 47.75 }, -- bone
		{ "gold coin", chance = 29, count = 90 },
		{ 3114, chance = 20 }, -- skull
		{ "bony tail", chance = 9.78 },
		{ "plate armor", chance = 8 },
		{ "bone club", chance = 4.95 },
		{ "bone shield", chance = 2 },
		{ "green mushroom", chance = 1.35 },
		{ "hardened bone", chance = 0.96 },
		{ "health potion", chance = 0.54 },
		{ "bonebeast trophy", chance = 0.12 },
		{ "stone skin amulet", chance = 0.0935 },
	},

	resists = { earth = 100, fire = -10, ["life drain"] = 100, drown = 100, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 }, over_time = { condition = "poison", total = 100, every = 4 } },
		{ element = "earth", damage = { 50, 90 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ element = "life drain", damage = { 25, 47 }, chance = 10, radius = 3, effect = "red magic" },
		-- poison
		{ over_time = { condition = "poison", total = { 50, 60 }, every = 2 }, chance = 10, radius = 3, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = { 70, 80 }, every = 2 }, chance = 10, length = 6, effect = "poison area" },
		{ slows = { by = 0.6, lasts = 13 }, chance = 15 },
	},

	armor = 40, defense = 30, mitigation = 1.82,
	defenses = {
		{ heals = { 50, 60 }, chance = 15, effect = "poison hit" },
	},
})
