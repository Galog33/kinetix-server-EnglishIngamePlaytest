-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Infernoid Soul", {
	health = 95, experience = 115, speed = 92,
	outfit = { look = 242 },
	race = "fire",
	corpse = 53107,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2788, class = "elemental", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Crimson Court.",
	},

	avoids = { "energy", "poison" },

	loot = {
		{ 3031, chance = 64.59, count = 15 }, -- gold coin
		{ "mana potion", chance = 20.44 },
		{ 3449, chance = 19.59, count = 9 }, -- burst arrow
		{ "infernoid ember", chance = 7.95 },
		{ "fire mushroom", chance = 2.98 },
		{ 2920, chance = 1.95 }, -- torch
		{ "coal", chance = 0.5 },
		{ "might ring", chance = 0.14 },
	},

	resists = { energy = -10, fire = 30, ice = -15, death = 5 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "fire", damage = { 5, 20 }, chance = 18, range = 5, effect = "fire attack", missile = "fire" },
	},

	armor = 2, defense = 5, mitigation = 0.12,
})
