monster("Choking Fear", {
	health = 5800, experience = 4700, speed = 190,
	outfit = { look = 586 },
	race = "undead",
	corpse = 20159,

	bestiary = {
		number = 1015, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "All over the surface of Upper Roshamuul and Nightmare Isles.",
	},

	retarget = { every = 4, chance = 5 },
	avoids = { "energy" },

	says = { "Ah, sweet air... don't you miss it?", "Murr tat muuza!", "kchh", "hsssss" },

	loot = {
		{ "gold coin", chance = 92.5, count = 100 },
		{ "platinum coin", chance = 92.5, count = 8 },
		{ "brown crystal splinter", chance = 48.562, count = 2 },
		{ "great mana potion", chance = 18.5, count = 3 },
		{ "great spirit potion", chance = 18.5, count = 3 },
		{ "ultimate health potion", chance = 17.575, count = 3 },
		{ "dead weight", chance = 13.116 },
		{ "hemp rope", chance = 13.116 },
		{ "blue crystal splinter", chance = 9.25, count = 3 },
		{ "brown piece of cloth", chance = 5.55 },
		{ 3052, chance = 4.97 }, -- life ring
		{ "yellow piece of cloth", chance = 3.238 },
		{ "beastslayer axe", chance = 3.043 },
		{ 3051, chance = 2.775 }, -- energy ring
		{ 3098, chance = 2.775 }, -- ring of healing
		{ "guardian shield", chance = 1.424 },
		{ "green crystal shard", chance = 1.424 },
		{ "red piece of cloth", chance = 1.15 },
		{ "shadow sceptre", chance = 1.1 },
		{ "traditional sai", chance = 0.958 },
		{ "terra boots", chance = 0.666 },
		{ "spellbook of mind control", chance = 0.666 },
		{ "underworld rod", chance = 0.666 },
		{ "terra mantle", chance = 0.588 },
		{ "springsprout rod", chance = 0.472 },
		{ "cluster of solace", chance = 0.35 },
	},

	resists = { physical = 10, energy = 2, earth = 100, fire = 100, ice = 10, death = 55 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 499 }, over_time = { condition = "poison", total = 600, every = 4 } },
		-- poison
		{ over_time = { condition = "poison", total = { 700, 900 }, every = 2 }, chance = 10, length = 5, effect = "poison hit" },
		{ element = "physical", damage = { 0, 300 }, chance = 10, radius = 1, effect = "sleep", missile = "explosion", aim = "target" },
		{ slows = { by = 0.8, lasts = 15 }, chance = 20, radius = 1, effect = "sleep", missile = "explosion", aim = "target" },
		{ element = "mana drain", damage = { 130, 300 }, chance = 10, radius = 4, effect = "red sound" },
		{ "choking fear drown", chance = 20 },
		{ element = "death", damage = { 250, 500 }, chance = 20, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 67, defense = 35, mitigation = 3.08,
	defenses = {
		{ heals = { 80, 150 }, chance = 10, effect = "blue magic" },
	},
})
