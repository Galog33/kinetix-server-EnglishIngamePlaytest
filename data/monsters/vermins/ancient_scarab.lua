monster("Ancient Scarab", {
	health = 1000, experience = 720, speed = 109,
	outfit = { look = 79 },
	race = "venom",
	corpse = 6021,

	bestiary = {
		number = 79, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Ankrahmun Library Tomb, Stone Tomb, Peninsula Tomb, Mother of Scarabs Lair, Kha'zeel Scarab Lair, deep in Larva Caves (found beneath steps underground), Lion's Rock, Arena and Zoo Quarter and beneath Fenrock.",
	},

	prefers = { nearest = 70, weakest = 20, random = 10 },
	steady = 80,
	avoids = { "fire", "energy" },

	loot = {
		{ "scarab amulet", chance = 3.41 },
		{ 3025, chance = 2.5 }, -- ancient amulet
		{ "gold coin", count = 187 },
		{ "small emerald", chance = 6, count = 3 },
		{ "small amethyst", chance = 6, count = 4 },
		{ "scarab coin", chance = 8, count = 2 },
		{ 3046, chance = 11.48 }, -- magic light wand
		{ "daramian waraxe", chance = 0.3 },
		{ "plate armor", chance = 5 },
		{ "scarab shield", chance = 0.48 },
		{ "strong health potion", chance = 1.5 },
		{ "springsprout rod", chance = 1 },
		{ "terra hood", chance = 0.49 },
		{ "scarab pincers", chance = 7 },
	},

	resists = { physical = 10, energy = 20, earth = 100, fire = -20, ice = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 }, over_time = { condition = "poison", total = 56, every = 4 } },
		{ element = "earth", damage = { 15, 145 }, chance = 20, range = 7, effect = "poison area", missile = "poison" },
		{ slows = { by = 0.7, lasts = 25 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = { 440, 520 }, every = 2 }, chance = 30, radius = 5, effect = "poison area" },
	},

	armor = 36, defense = 30, mitigation = 1.35,
	defenses = {
		{ hastens = { by = 0.38, lasts = 5 }, chance = 15, effect = "red magic" },
	},

	summons = {
		most = 3,
		{ "Larva", chance = 10 },
	},
})
