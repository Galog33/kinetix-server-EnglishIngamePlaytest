monster("Enraged Soul", {
	health = 150, experience = 120, speed = 80,
	outfit = { look = 568 },
	race = "undead",
	corpse = 19051,
	illusionable = true, pushes_creatures = false,

	retarget = { every = 5, chance = 8 },

	loot = {
		{ 3282, chance = 10.61 }, -- morning star
		{ 3292, chance = 7.02 }, -- combat knife
		{ 3740, chance = 14.4 }, -- shadow herb
		{ 3565, chance = 8.81 }, -- cape
		{ 2828, chance = 1.31 }, -- book
		{ 5909, chance = 1.94 }, -- white piece of cloth
		{ 9690, chance = 1.87 }, -- ghostly tissue
		{ 3432, chance = 0.86 }, -- ancient shield
		{ 3049, chance = 0.18 }, -- stealth ring
	},

	resists = { physical = 100, earth = 100, ["life drain"] = 100, drown = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", skill = 30, attack = 40 },
		{ element = "life drain", damage = { 25, 45 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 10, defense = 10, mitigation = 0.51,
})
