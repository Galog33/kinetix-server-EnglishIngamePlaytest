-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Lizard Henchman", {
	health = 58, experience = 70, speed = 76,
	outfit = { look = 1927, head = 117, body = 4, legs = 56, feet = 11 },
	corpse = 53078,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2781, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Targuna, Hidden Lizard Temple, and east Trapwood.",
	},

	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, chance = 70.98, count = 15 }, -- gold coin
		{ 3447, chance = 19.77, count = 14 }, -- arrow
		{ "health potion", chance = 15.47 },
		{ "spear", chance = 10.52 },
		{ "sail pass", chance = 10.46 },
		{ "lizard tail", chance = 3.9 },
		{ 3457, chance = 1.86 }, -- shovel
		{ "lizard scale", chance = 0.99 },
		{ "lizard leather", chance = 0.91 },
		{ "sentinel shield", chance = 0.76 },
	},

	resists = { earth = 15, fire = -15, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ element = "earth", damage = { 2, 10 }, chance = 15, range = 5, effect = "poison hit", missile = "spear" },
	},

	armor = 2, defense = 5, mitigation = 0.12,
})
