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
		{ "crystal necklace", chance = 0.5 },
		{ "gold coin", chance = 92.5, count = 341 },
		{ "small amethyst", chance = 5.85, count = 2 },
		{ "platinum coin", chance = 2.25, count = 3 },
		{ "mind stone", chance = 0.07 },
		{ "giant sword", chance = 1.25 },
		{ "crowbar", chance = 10.5 },
		{ "plate armor", chance = 3.4 },
		{ "dark armor", chance = 6.25 },
		{ 3449, chance = 8.35, count = 12 }, -- burst arrow
		{ 3456, chance = 4.85 }, -- pick
		{ "steel boots", chance = 0.3 },
		{ "meat", chance = 40, count = 6 },
		{ "skull helmet", chance = 0.01 },
		{ "soul orb", chance = 5.35 },
		{ 6299, chance = 0.25 }, -- death ring
		{ "demonic essence", chance = 13.85 },
		{ "dreaded cleaver", chance = 0.4 },
		{ "chaos mace", chance = 0.8 },
		{ "great health potion", chance = 1 },
		{ "metal spike", chance = 4.85 },
	},

	resists = { physical = 20, energy = 100, earth = 20, fire = 30, ice = -15, holy = -3, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "physical", damage = { 0, 200 }, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 35, defense = 30, mitigation = 1.74,
	defenses = {
		{ hastens = { by = 0.42, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
