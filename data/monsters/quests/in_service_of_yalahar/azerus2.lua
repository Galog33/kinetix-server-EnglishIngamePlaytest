monster("Azerus2", {
	name = "Azerus",
	description = "Azerus",
	health = 26000, experience = 6000, speed = 143,
	outfit = { look = 309 },

	retarget = { every = 5, chance = 8 },
	steady = 85,
	avoids = { "fire", "energy", "poison" },
	events = { "AzerusDeath" },

	says = {
		"The ultimate will finally consume this unworthy existence!",
		"My masters and I will tear down barriers and join the ultimate in its realm!",
		"The power of the Yalahari will all be mine!",
		"He who has returned from beyond has taught me secrets you can't even grasp!",
		"You can't hope to penetrate my shields!",
		"Do you really think you could beat me?",
		"We will open the rift for a new time to come!",
		"The end of times has come!",
		"The great machinator will make his entrance soon!",
		"You might scratch my shields but they will never break!",
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "mana drain", damage = { 0, 3800 }, chance = 15, range = 7, radius = 4, effect = "big clouds", missile = "fire" },
		{ element = "death", damage = { 0, 524 }, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "fire", damage = { 300, 1050 }, chance = 10, length = 8, effect = "fire attack" },
	},

	armor = 40, defense = 65,
	defenses = {
		{ heals = { 400, 900 }, chance = 11, effect = "green magic" },
	},

	summons = {
		most = 10,
		{ "Rift Worm", every = 3, chance = 30, most = 8 },
		{ "Rift Brood", every = 3, chance = 30, most = 8 },
		{ "Rift Scythe", every = 3, chance = 30, most = 8 },
		{ "War Golem", every = 3, chance = 30, most = 5 },
	},
})
