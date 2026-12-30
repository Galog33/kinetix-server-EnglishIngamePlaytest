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
		{ "platinum coin", chance = 82, count = 4 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 75, count = 158 }, -- ASSUMED(15.40): the chance
		{ "soul orb", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "demonic essence", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "great health potion", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "assassin star", chance = 9.1, count = 3 }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 9 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "double axe", chance = 6.4 }, -- ASSUMED(15.40): the chance
		{ "cat's paw", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "jewelled backpack", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 100, earth = 100, fire = 100, ice = 100, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 660, 1280 } },
	},

	armor = 64, defense = 72,
})
