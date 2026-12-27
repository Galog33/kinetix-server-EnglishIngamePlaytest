monster("Mitmah Vanguard", {
	description = "Mitmah Vanguard",
	health = 200000, experience = 300000, speed = 350,
	outfit = { look = 1716 },
	corpse = 44687,
	reward_boss = true,

	boss = { number = 2464, rank = "archfoe" },

	retarget = false,
	steady = 95,
	events = { "iksupanBossesDeath" },

	says = { "You're the intruder.", "Awrrrgh!" },
	shouts = {
		"Die, human. Now!",
		"FEAR THE CURSE!",
		"The iks have always been ours.",
		"Hwaaarrrh!!!",
		"Wraaahgh?!",
		"NOW TREMBLE!",
	},

	loot = {
		{ "gold coin", count = 360 },
		{ "platinum coin", chance = 20, count = 60 },
		{ "great health potion", chance = 40, count = 13 },
		{ "broken mitmah necklace", chance = 40 },
		{ "crystal of the mitmah", chance = 40 },
		{ "great spirit potion", chance = 25.53, count = 9 },
		{ "great mana potion", chance = 34.04, count = 13 },
		{ "white gem", chance = 15 },
		{ "yellow gem", chance = 15, count = 2 },
		{ "blue gem", chance = 15 },
		{ "broken mitmah chestplate", chance = 9 },
		{ "giant sapphire", chance = 9 },
		{ "splintered mitmah gem", chance = 9 },
		{ "amber with a bug", chance = 3.19 },
		{ "amber", chance = 5.32 },
		{ "stoic iks boots", chance = 0.452 },
		{ "stoic iks casque", chance = 0.372 },
		{ "stoic iks chestplate", chance = 0.545 },
		{ "stoic iks robe", chance = 0.545 },
		{ "stoic iks culet", chance = 0.362 },
		{ "stoic iks faulds", chance = 0.46 },
		{ "stoic iks headpiece", chance = 0.552 },
		{ "stoic iks sandals", chance = 0.665 },
		{ "stoic iks cuirass", chance = 0.382 },
	},

	resists = { energy = -5, earth = 100, fire = 30, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 600, 800 }, every = 1.5 },
		{ element = "energy", damage = { 300, 400 }, chance = 25, range = 8, effect = "energy hit", missile = "bolt" }, -- bolt
		{ element = "energy", damage = { 500, 1200 }, chance = 20, length = 12, effect = "energy hit" }, -- beam
		{ element = "energy", damage = { 4300, 5970 }, every = 4, chance = 10, radius = 10, effect = "slash" }, -- slash ring
		{ "boulder ring", damage = { 460, 850 }, chance = 20 },
		{ "root", every = 4, chance = 10 },
	},

	armor = 150, defense = 150,
	defenses = {
		{ heals = { 1000, 2500 }, every = 10, chance = 10, effect = "blue magic" },
	},
})
