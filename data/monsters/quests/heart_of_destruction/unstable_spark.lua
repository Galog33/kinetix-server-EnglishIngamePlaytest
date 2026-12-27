monster("Unstable Spark", {
	health = 10500, experience = 1500, speed = 139,
	outfit = { look = 290 },
	race = "venom",
	pushes_creatures = false,

	retarget = { every = 4, chance = 15 },
	events = { "SparkDeath" },

	resists = { physical = -10, energy = -10, earth = -10, fire = -10, ["life drain"] = -10, ["mana drain"] = -10, drown = -10, ice = -10, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "physical", damage = { 180, 500 }, chance = 20, radius = 6, effect = "energy loss", missile = "energy ball", aim = "target" },
		{ element = "physical", damage = { 300, 700 }, chance = 15, length = 10, effect = "teleport" },
		{ element = "physical", damage = { 180, 350 }, chance = 20, radius = 8, effect = "poff" },
	},

	armor = 70, defense = 80,
})
