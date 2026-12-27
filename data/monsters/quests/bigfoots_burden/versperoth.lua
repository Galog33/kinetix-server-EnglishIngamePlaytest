monster("Versperoth", {
	description = "Versperoth",
	health = 100000, experience = 30000, speed = 0,
	outfit = { look = 295 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },
	events = { "VersperothDeath" },

	says = { "GrrroaR!", "Waaaah!" },
	shouts = { "GROWL!" },

	resists = { physical = 30, energy = 45, fire = 50, ice = 45, holy = 40, death = 55 },

	attacks = {
		{ "melee", skill = 120, attack = 115, every = 1.2 },
		{ element = "fire", damage = { 700, 1615 }, every = 1, chance = 40, range = 5, length = 8, spread = 3, effect = "fire area" },
		{ "melee", damage = { 750, 950 }, every = 1, chance = 25 },
	},

	armor = 55, defense = 55,
})
