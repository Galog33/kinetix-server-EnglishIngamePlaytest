monster("Pirate Cutthroat", {
	health = 325, experience = 175, speed = 107,
	outfit = { look = 96 },
	corpse = 18198,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 248, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Nargor, Tyrsung on the ship, Yalahar, Krailos Steppe and The Cave.",
	},

	retarget = { every = 4, chance = 15 },
	flees_below = 20,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Give up!", "Plundeeeeer!", "Hiyaa!" },

	loot = {
		{ "gold coin", chance = 78, count = 50 },
		{ "scale armor", chance = 3 },
		{ "steel shield", chance = 2.8 },
		{ 5090, chance = 1 }, -- treasure map
		{ "rum flask", chance = 0.09 },
		{ "light shovel", chance = 2 },
		{ 5792, chance = 0.11 }, -- die
		{ "pirate knee breeches", chance = 0.98 },
		{ "pirate bag", chance = 1 },
		{ "hook", chance = 0.55 },
		{ "eye patch", chance = 0.45 },
		{ "peg leg", chance = 0.5 },
		{ "compass", chance = 10.12 },
	},

	resists = { earth = 10, fire = -5, ice = -5, holy = 20, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 170 }, over_time = { condition = "poison", total = 10, every = 4 } },
		{ element = "physical", damage = { 0, 95 }, chance = 20, range = 3, radius = 1, effect = "explosion", missile = "explosion", aim = "target" },
	},

	armor = 15, defense = 25, mitigation = 1.14,
})
