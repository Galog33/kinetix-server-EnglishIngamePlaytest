-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Lizard Swordmaster", {
	health = 68, experience = 80, speed = 76,
	outfit = { look = 1929, head = 117, body = 4, legs = 11, feet = 6 },
	corpse = 53086,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2783, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Hidden Lizard Temple and east Trapwood.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "My zzword will guide me!", "Thizz will be your end!" },

	loot = {
		{ 3031, chance = 64.78, count = 22 }, -- gold coin
		{ "health potion", chance = 15.28 },
		{ 3447, chance = 14.67, count = 14 }, -- arrow
		{ "lizard tail", chance = 5.91 },
		{ "lizard scale", chance = 1.25 },
		{ "templar scytheblade", chance = 1.1 },
		{ "lizard leather", chance = 1.03 },
		{ "salamander shield", chance = 0.61 },
	},

	resists = { earth = 20, fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "earth", damage = { 4, 15 }, chance = 15, range = 1, effect = "poison hit" },
	},

	armor = 3, defense = 5, mitigation = 0.12,
})
