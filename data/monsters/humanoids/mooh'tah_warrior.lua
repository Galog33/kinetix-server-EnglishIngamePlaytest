monster("Mooh'Tah Warrior", {
	health = 1200, experience = 900, speed = 110,
	outfit = { look = 611 },
	corpse = 21091,

	bestiary = {
		number = 1051, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Oramond/Southern Plains, Minotaur Hills, Oramond Dungeon (depending on Magistrate votes), Underground Glooth Factory.",
	},

	retarget = { every = 2, chance = 4 },
	prefers = { nearest = 100 },

	says = { "Feel the power of the Mooh'Tah!", "Ommm!" },

	loot = {
		{ "gold coin", count = 119 },
		{ "platinum coin", chance = 45.45, count = 3 },
		{ 21202, chance = 18.97 }, -- mooh'tah shell
		{ "strong mana potion", chance = 9.29 },
		{ "strong health potion", chance = 8.5 },
		{ "small ruby", chance = 7.71 },
		{ "small emerald", chance = 6.32 },
		{ "small amethyst", chance = 5.34 },
		{ "minotaur leather", chance = 5.34 },
		{ "minotaur horn", chance = 4.55, count = 2 },
		{ "small topaz", chance = 4.35 },
		{ 3094, chance = 1.58 }, -- sword ring
		{ "cowtana", chance = 1.38 },
		{ 21166, chance = 1.38 }, -- mooh'tah plate
		{ "knight armor", chance = 0.99 },
		{ "red piece of cloth", chance = 0.79 },
		{ "knight legs", chance = 0.59 },
		{ "guardian shield", chance = 0.59 },
		{ 7401, chance = 0.16 }, -- minotaur trophy
	},

	resists = { physical = 5, energy = 5, earth = 10, fire = 15, ice = 10, death = 15 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", skill = 45, attack = 80 },
		{ element = "energy", damage = { 150, 200 }, chance = 14, length = 4, effect = "yellow energy" },
		{ element = "physical", damage = { 0, 135 }, chance = 11, range = 7, effect = "explosion", missile = "large rock" },
		{ element = "life drain", damage = { 50, 150 }, chance = 15, radius = 3, effect = "hit area" },
		{ "mooh'tah master skill reducer", chance = 19, range = 7 },
	},

	armor = 37, defense = 37, mitigation = 1.35,
	defenses = {
		{ heals = { 110, 160 }, chance = 22, effect = "blue magic" },
		{ "haste", chance = 8 },
	},
})
