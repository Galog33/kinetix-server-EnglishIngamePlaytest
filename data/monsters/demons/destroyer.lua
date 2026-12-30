monster("Destroyer", {
	health = 3700, experience = 2500, speed = 150,
	outfit = { look = 236 },
	race = "undead",
	corpse = 6319,

	bestiary = {
		number = 287, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Pits of Inferno, Formorgar Mines, Alchemist Quarter, Oramond Dungeon and Grounds of Destruction.",
	},

	steady = 70,
	avoids = { "fire", "poison" },

	says = { "Destructiooooon!", "It's a good day to destroy!" },
	shouts = { "COME HERE AND DIE!" },

	loot = {
		{ "gold coin", chance = 92.5, count = 341 },
		{ "meat", chance = 54.8, count = 6 },
		{ "demonic essence", chance = 18.9 },
		{ "crowbar", chance = 14.9 },
		{ 3449, chance = 11, count = 12 }, -- burst arrow
		{ "dark armor", chance = 10.2 },
		{ "small amethyst", chance = 7.5, count = 2 },
		{ "soul orb", chance = 6.92 },
		{ "metal spike", chance = 6.89 },
		{ 3456, chance = 6.07 }, -- pick
		{ "plate armor", chance = 4.92 },
		{ "platinum coin", chance = 3.88, count = 3 },
		{ "giant sword", chance = 1.25 },
		{ "great health potion", chance = 1 },
		{ "steel boots", chance = 0.834 },
		{ "dreaded cleaver", chance = 0.803 },
		{ "chaos mace", chance = 0.8 },
		{ "mind stone", chance = 0.6 },
		{ "crystal necklace", chance = 0.5 },
		{ "skull helmet", chance = 0.123 },
		{ 6299, chance = 0.123 }, -- death ring
	},

	resists = { physical = 20, energy = 100, earth = 20, fire = 30, ice = -15, holy = -3, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "physical", damage = { 0, 200 }, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 35, defense = 30, mitigation = 2.76,
	defenses = {
		{ hastens = { by = 0.42, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
