monster("Greed", {
	description = "Greed",
	health = 1000, experience = 0, speed = 190,
	outfit = { look = 293 },
	race = "venom",
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 2, chance = 25 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 940 } },
		{ element = "physical", damage = { 200, 600 }, chance = 15, radius = 6, effect = "energy loss", missile = "energy ball", aim = "target" },
		{ element = "physical", damage = { 300, 700 }, chance = 20, length = 9, effect = "teleport" },
		{ element = "physical", damage = 0, chance = 20, radius = 7, effect = "poff" },
		{ "anomaly break", chance = 40 },
	},

	armor = 50, defense = 50,
})
