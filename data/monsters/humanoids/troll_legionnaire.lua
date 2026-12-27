monster("Troll Legionnaire", {
	health = 210, experience = 140, speed = 100,
	outfit = { look = 53 },
	corpse = 5998,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 541, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Old Beregar mines. In group with Furious Trolls almost all the time.",
	},

	retarget = { every = 2, chance = 5 },
	prefers = { nearest = 100 },
	distance = 4, flees_below = 30,

	says = { "Attack!", "Graaaaar!" },

	loot = {
		{ "gold coin", chance = 92, count = 155 },
		{ 3049, chance = 0.56 }, -- stealth ring
		{ "throwing star", chance = 28, count = 10 },
		{ "frosty ear of a troll", chance = 5.12 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 35 } },
		{ element = "physical", damage = { 0, 130 }, chance = 18, range = 6, missile = "throwing star" },
	},

	armor = 12, defense = 9, mitigation = 0.64,
	defenses = {
		{ invisible = 10, chance = 18, effect = "blue magic" },
		{ heals = { 17, 25 }, chance = 28, effect = "blue magic" },
	},
})
