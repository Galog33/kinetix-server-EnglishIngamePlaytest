monster("Mr. Punish", {
	description = "Mr. Punish",
	health = 22000, experience = 9000, speed = 235,
	outfit = { look = 234 },
	race = "undead",
	corpse = 6330,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 303, rank = "nemesis" },

	retarget = { every = 2, chance = 5 },
	flees_below = 2000, steady = 50,

	says = { "I kept my axe sharp, especially for you!", "Time for a little torturing practice!", "Scream for me!" },

	loot = {
		{ 6537 }, -- mr. punish's handcuffs
	},

	resists = { energy = 100, earth = 100, fire = 100, ice = 100, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 660, 1280 } },
	},

	armor = 64, defense = 72,
})
