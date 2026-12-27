monster("Barbaria", {
	description = "Barbaria",
	health = 345, experience = 355, speed = 140,
	outfit = { look = 264, head = 78, body = 97, legs = 95, feet = 121 },
	corpse = 18058,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 440, rank = "nemesis" },

	retarget = false,
	distance = 4,

	says = {
		"To me, creatures of the wild!",
		"My instincts tell me about your cowardice.",
		"Mine is the power of rage!",
		"I'll be triumphant!",
	},

	loot = {
		{ 3031, chance = 48, count = 35 }, -- gold coin
		{ 3358, chance = 11 }, -- chain armor
		{ 3347, chance = 12.5 }, -- hunting spear
		{ 7343, chance = 1 }, -- fur bag
		{ 2920, chance = 25 }, -- torch
		{ 2824, chance = 15 }, -- book
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 60, attack = 20 },
		{ element = "physical", damage = { 30, 80 }, chance = 34, range = 7, radius = 1, missile = "snowball", aim = "target" },
		{ element = "energy", damage = { 35, 70 }, every = 3, chance = 20, range = 7, effect = "energy hit", missile = "fire" },
	},

	armor = 10, defense = 10, mitigation = 0.7,
	defenses = {
		{ heals = { 50, 80 }, every = 1, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "War Wolf", chance = 40 },
	},
})
