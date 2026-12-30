-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Pirate Navigator", {
	health = 64, experience = 75, speed = 77,
	outfit = { look = 93 },
	corpse = 53099,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2776, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Aragonia, Goroma.",
	},

	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, chance = 69.97, count = 16 }, -- gold coin
		{ "mana potion", chance = 24.62 },
		{ 3447, chance = 20.04, count = 14 }, -- arrow
		{ "sail pass", chance = 9.48 },
		{ "spear", chance = 5.55 },
		{ "gold tooth", chance = 4.79 },
		{ 3003, chance = 2.7 }, -- rope
		{ "bandana", chance = 1.12 },
		{ "empty goldfish bowl", chance = 1 },
		{ "eye patch", chance = 0.12 },
		{ "peg leg", chance = 0.12 },
		{ "hook", chance = 0.11 },
	},

	resists = { physical = -10, energy = -5, fire = -10, ice = 5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 22 } },
		{ element = "ice", damage = { 3, 13 }, chance = 15, range = 5, effect = "ice attack", missile = "small ice" },
	},

	armor = 2, defense = 5, mitigation = 0.08,
})
