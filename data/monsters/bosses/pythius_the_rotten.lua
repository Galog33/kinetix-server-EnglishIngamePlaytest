monster("Pythius The Rotten", {
	description = "Pythius The Rotten",
	health = 9000, experience = 7000, speed = 175,
	outfit = { look = 231 },
	race = "undead",
	corpse = 7349,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire" },
	events = { "PythiusTheRottenDeath" },

	shouts = {
		"YOU'LL NEVER GET MY TREASURE!",
		"MINIONS, MEET YOUR NEW BROTHER!",
		"YOU WILL REGRET THAT YOU ARE BORN!",
		"YOU MADE A HUGE WASTE!",
	},

	resists = { energy = 100, earth = 100, ["life drain"] = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 475 } },
		{ element = "physical", damage = { 165, 200 }, chance = 16, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "earth", damage = { 55, 155 }, chance = 17, range = 7, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "earth", damage = { 333, 413 }, every = 2.5, chance = 14, length = 8, spread = 3, effect = "poison area" },
		{ element = "mana drain", damage = { 85, 110 }, every = 2.5, chance = 22, range = 7, radius = 4, effect = "energy loss", missile = "ice", aim = "target" },
		{ slows = { by = 0.3, lasts = 30 }, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		-- curse
		{ chance = 15, range = 7, effect = "ice attack", missile = "ice" }, -- it only shows; the file of Canary has a condition without damage
	},

	armor = 40, defense = 45,

	summons = {
		most = 2,
		{ "Undead Gladiator", every = 1, chance = 10 },
	},
})
