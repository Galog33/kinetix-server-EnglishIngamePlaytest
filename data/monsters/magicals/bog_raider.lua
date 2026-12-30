monster("Bog Raider", {
	health = 1300, experience = 800, speed = 125,
	outfit = { look = 299 },
	race = "venom",
	corpse = 8123,
	light = { level = 4, color = 30 },
	pushes_creatures = false,

	bestiary = {
		number = 460, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Underneath Malada and Talahu, Edron Bog Raider Cave in Stonehome, Edron Earth Elemental Cave, Alchemist Quarter, Vengoth Castle, Robson Isle. Oramond Hydra/Bog Raider Cave.",
	},

	steady = 60,
	avoids = { "fire", "energy", "poison" },

	says = { "Tchhh!", "Slurp!" },

	loot = {
		{ "gold coin", chance = 92.09, count = 105 },
		{ "boggy dreads", chance = 9.87 },
		{ "great health potion", chance = 2.03 },
		{ "plate legs", chance = 2.02 },
		{ "great spirit potion", chance = 2.01 },
		{ "springsprout rod", chance = 1.02 },
		{ "ultimate health potion", chance = 0.75 },
		{ "belted cape", chance = 0.58 },
		{ "paladin armor", chance = 0.14 },
	},

	resists = { physical = -5, energy = -10, earth = 30, fire = 85, ice = -5, holy = -5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 183 }, over_time = { condition = "poison", total = 80, every = 4 } },
		{ element = "life drain", damage = { 90, 140 }, chance = 10, range = 7, effect = "red magic" },
		{ element = "earth", damage = { 100, 175 }, chance = 10, radius = 3, effect = "bubbles" },
		{ element = "earth", damage = { 96, 110 }, chance = 15, range = 7, missile = "small earth" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 15, range = 7, effect = "small plants" },
	},

	armor = 20, mitigation = 1.22,
	defenses = {
		{ heals = { 65, 95 }, chance = 10, effect = "blue magic" },
	},
})
