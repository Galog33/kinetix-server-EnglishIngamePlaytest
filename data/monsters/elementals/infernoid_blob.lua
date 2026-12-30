-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Infernoid Blob", {
	health = 85, experience = 100, speed = 85,
	outfit = { look = 49 },
	race = "fire",
	corpse = 53106,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2786, class = "elemental", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Crimson Court.",
	},

	avoids = { "energy", "poison" },

	loot = {
		{ 3031, chance = 59, count = 14 }, -- gold coin
		{ "mana potion", chance = 24.59 },
		{ "sail pass", chance = 9.95 },
		{ "infernoid ember", chance = 5.47 },
		{ "fire mushroom", chance = 2.1 },
		{ "coal", chance = 0.43 },
		{ "might ring", chance = 0.19 },
	},

	resists = { energy = -10, fire = 30, ice = -15 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "fire", damage = { 5, 25 }, chance = 15, range = 5, effect = "fire attack", missile = "fire" },
	},

	armor = 2, defense = 5, mitigation = 0.12,
})
