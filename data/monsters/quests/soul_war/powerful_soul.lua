monster("Powerful Soul", {
	health = 30000, experience = 0, speed = 80,
	outfit = { look = 568 },
	race = "undead",
	pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },

	resists = { physical = 100, earth = 100, ["life drain"] = 100, drown = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 2000, 3000 } },
		{ element = "life drain", damage = { 2000, 3000 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 90, defense = 80, mitigation = 3.19,
})
