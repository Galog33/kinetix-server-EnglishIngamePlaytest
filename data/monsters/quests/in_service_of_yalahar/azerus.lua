monster("Azerus", {
	description = "Azerus",
	health = 26000, experience = 6000, speed = 143,
	outfit = { look = 309 },
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	steady = 85,
	events = { "AzerusDeath" },

	says = {
		"The ultimate will finally consume this unworthy existence!",
		"My masters and I will tear down barriers and join the ultimate in its realm!",
		"The power of the Yalahari will all be mine!",
		"We will open the rift for a new time to come!",
		"He who has returned from beyond has taught me secrets you can't even grasp!",
		"The end of times has come!",
		"The great machinator will make his entrance soon!",
		"You might scratch my shields but they will never break!",
		"You can't hope to penetrate my shields!",
		"Do you really think you could beat me?",
		"Even without Yalahari shields, I'm still invincible!",
		"Creation must be undone! We will join the ultimate in the annihiliverse!",
		"The rift is tearing at me, I can't control it much longer ... Master, where are you?",
		"Even gods are HIS pawns and HE laughs about creation! And you are trying to stop his minions?",
		"Don't you understand? Gods, Yalarahi, Humans we are all doing HIS bidding all the time!",
	},

	resists = { energy = 15, earth = 15, fire = 15, ice = 15, holy = 15, death = 15 },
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
		{ "Rift Worm", every = 0.03, most = 8 },
		{ "Rift Brood", every = 0.03, most = 8 },
		{ "Rift Scythe", every = 0.03, most = 8 },
		{ "War Golem", every = 0.03, most = 5 },
	},
})
