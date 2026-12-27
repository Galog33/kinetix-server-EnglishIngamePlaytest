monster("Dragon Lord", {
	health = 1900, experience = 2100, speed = 100,
	outfit = { look = 39 },
	corpse = 5984,
	illusionable = true,

	bestiary = {
		number = 39, class = "dragon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Ankrahmun Dragon Lairs, Banshee Quest final room (level 60+ to open the door), Deeper Cyclopolis past the Dragon Spawn (level 30+ to open the door), Draconia, Edron Dragon Lair, Fibula Dungeon (level 50+ to open the door), Maze of Lost Souls (level 30+ to open the door), Pits of Inferno Dragon Lair, Dragon Lord hole in Plains of Havoc, Carlin Dragon Lair, Thais Dragon Lair, Goroma Dragon Lairs, Hot Spot, Venore Dragon Lair, Arena and Zoo Quarter(Yalahar), beneath Fenrock, Darashia Dragon Lair, Razachai, Dragonblaze Peaks, Ferumbras Citadel, Fury Dungeon, Lower Spike, Krailos Steppe.",
	},

	flees_below = 300, steady = 80,
	events = { "TheGreatDragonHuntDeath" },

	shouts = { "YOU WILL BURN!", "ZCHHHHHHH" },

	loot = {
		{ "gold coin", chance = 95.3, count = 237 },
		{ "dragon ham", chance = 79.79, count = 2 },
		{ "green mushroom", chance = 12.03 },
		{ 2842, chance = 9.59 }, -- gemmed book
		{ "royal spear", chance = 9.38, count = 3 },
		{ "power bolt", chance = 5.92, count = 7 },
		{ "small sapphire", chance = 5.59 },
		{ 3051, chance = 4.55 }, -- energy ring
		{ "golden mug", chance = 3.31 },
		{ "red dragon scale", chance = 1.94 },
		{ "red dragon leather", chance = 1.15 },
		{ "strong health potion", chance = 0.8 },
		{ "life crystal", chance = 0.65 },
		{ "strange helmet", chance = 0.52 },
		{ "tower shield", chance = 0.41 },
		{ "fire sword", chance = 0.35 },
		{ "royal helmet", chance = 0.26 },
		{ "dragon slayer", chance = 0.22 },
		{ "dragon lord trophy", chance = 0.13 },
		{ "dragon scale mail", chance = 0.09 },
	},

	resists = { energy = 20, earth = 80, fire = 100, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 230 } },
		{ element = "fire", damage = { 100, 220 }, chance = 30, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 4, missile = "fire", aim = "target" },
		{ element = "fire", damage = { 150, 270 }, chance = 22, length = 8, spread = 3, effect = "fire area" },
	},

	armor = 34, defense = 34, mitigation = 1.29,
	defenses = {
		{ heals = { 57, 93 }, chance = 15, effect = "blue magic" },
	},
})
