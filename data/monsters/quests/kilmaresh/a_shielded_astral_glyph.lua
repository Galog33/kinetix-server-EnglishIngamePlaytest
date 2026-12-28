monster("A Shielded Astral Glyph", {
	description = "a shielded astral glyph",
	health = 300000, experience = 0, speed = 235,
	outfit = { item = 24226 },
	race = "undead",
	reward_boss = true,

	retarget = false,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 780 } },
		{ element = "energy", damage = { 0, 776 }, chance = 25, radius = 3, effect = "blocked hit" },
		{ element = "mana drain", damage = { 200, 400 }, chance = 25, radius = 5, effect = "blue magic" },
	},

	armor = 199, defense = 199,
	defenses = {
		{ heals = { 0, 118 }, chance = 20, effect = "blue magic" },
	},
})
