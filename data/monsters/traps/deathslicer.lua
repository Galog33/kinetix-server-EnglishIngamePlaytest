monster("Deathslicer", {
	health = 8200, experience = 0, speed = 100,
	outfit = { look = 102 },
	race = "undead",
	corpse = 3138,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ 3135, chance = 12 }, -- wooden trash. ASSUMED(15.40): the chance
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "energy", damage = { 200, 400 }, chance = 25, radius = 2, effect = "blocked hit" },
	},

	armor = 15, defense = 15, mitigation = 3.66,
})
