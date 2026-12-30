-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Infernoid Hound", {
	health = 86, experience = 102, speed = 95,
	outfit = { look = 414 },
	race = "fire",
	corpse = 53105,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2787, class = "elemental", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Crimson Court.",
	},

	avoids = { "energy", "poison" },

	loot = {
		{ 3031, chance = 69.9, count = 20 }, -- gold coin
		{ 3447, chance = 49.86, count = 9 }, -- arrow
		{ "health potion", chance = 30.64 },
		{ "infernoid ember", chance = 5.79 },
		{ "wolf paw", chance = 4.29 },
		{ "meat", chance = 1.67 },
		{ "might ring", chance = 0.07 },
	},

	resists = { energy = -5, earth = 5, fire = 15, ice = -10, holy = -10, death = 5 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "fire", damage = { 5, 25 }, chance = 15, length = 3, effect = "fire area" },
	},

	armor = 3, defense = 5, mitigation = 0.12,
	defenses = {
		{ heals = { 2, 8 }, chance = 10, effect = "blue magic" },
	},
})
