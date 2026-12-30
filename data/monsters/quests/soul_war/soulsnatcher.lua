monster("Soulsnatcher", {
	health = 10000, experience = 0, speed = 80,
	outfit = { look = 1268, body = 94 },
	race = "undead",
	illusionable = true, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },

	resists = { earth = 100, ["life drain"] = 100, drown = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 1000, 1500 } },
		{ element = "physical", damage = { 1000, 1500 }, chance = 20, length = 3, spread = 2, effect = "holy" },
		{ element = "physical", damage = { 1000, 1500 }, chance = 25, range = 7, effect = "holy area", missile = "holy" },
		{ element = "physical", damage = { 500, 1000 }, chance = 30, radius = 3, effect = "energy area" },
	},

	armor = 90, defense = 80, mitigation = 0.81,
})
