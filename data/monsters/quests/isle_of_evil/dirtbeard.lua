monster("Dirtbeard", {
	description = "Dirtbeard",
	health = 630, experience = 375, speed = 150,
	outfit = { look = 98 },
	corpse = 18197,
	reward_boss = true,

	boss = { number = 565, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	flees_below = 50,
	avoids = { "fire", "energy", "poison" },

	says = {
		"You are no match for the scourge of the seas!",
		"You move like a seasick whale!",
		"Yarr, death to all landlubbers!",
	},

	loot = {
		{ 3031, chance = 2, count = 95 }, -- gold coin
		{ 3035, chance = 30, count = 9 }, -- platinum coin
		{ 9375, chance = 1 }, -- pointed rabbitslayer
		{ 9382, chance = 1 }, -- helmet of nature
		{ 9374, chance = 1 }, -- odd hat
		{ 9401, chance = 2 }, -- shield nevermourn
	},

	resists = { earth = 20, fire = -10, ice = -5, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 125 } },
		{ element = "physical", damage = { 0, 100 }, chance = 30, range = 7, missile = "throwing star" },
		{ "melee", damage = 0, chance = 30 },
		{ "pirate corsair skill reducer", chance = 5 },
	},

	armor = 30, defense = 35, mitigation = 0.64,

	summons = {
		most = 2,
		{ "Pirate Marauder", every = 4, chance = 30 },
	},
})
