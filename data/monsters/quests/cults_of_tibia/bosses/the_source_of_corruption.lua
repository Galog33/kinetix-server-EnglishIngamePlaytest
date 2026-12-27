monster("The Source of Corruption", {
	description = "The Source Of Corruption",
	health = 500000, experience = 0, speed = 60,
	outfit = { look = 979 },
	race = "undead",
	corpse = 23567,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1500, rank = "archfoe" },

	retarget = { every = 5, chance = 20 },
	steady = 95,
	events = { "CultsOfTibiaBossDeath" },

	reflects = { physical = 15, energy = 15, earth = 15, fire = 15, ["life drain"] = 15, ["mana drain"] = 15, drown = 15, ice = 15, holy = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1500 } },
		{ "source of corruption wave", chance = 15 },
	},

	armor = 30, defense = 30,
})
