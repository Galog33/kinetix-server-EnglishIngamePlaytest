monster("Dazed Leaf Golem", {
	description = "dazed leaf golem",
	health = 10000, experience = 8000, speed = 175,
	outfit = { look = 573 },
	race = "undead",
	corpse = 19117,
	reward_boss = true,

	boss = { number = 1578, rank = "bane" },

	retarget = false,

	loot = {
		{ "gold coin", count = 442 },
		{ "white mushroom", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "small emerald", chance = 7 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
