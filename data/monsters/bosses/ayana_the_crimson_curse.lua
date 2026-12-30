-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Feral Werecrocodile.
monster("Ayana the Crimson Curse", {
	description = "Ayana the Crimson Curse",
	health = 17000, experience = 12400, speed = 110,
	outfit = { look = 1647, head = 57, body = 132, legs = 2, feet = 95, addons = 2 },
	corpse = 43767,
	prey = false,

	boss = { number = 2404, rank = "archfoe" },

	says = {
		"BRIZZLE!!!",
	},

	loot = {
		{ "platinum coin", count = { 2, 35 } },
		{ "small ruby", chance = 67, count = 4 },
		{ "magma amulet", chance = 44 },
		{ "moonlight crystals", chance = 34.6, count = 4 },
		{ "werecrocodile tongue", chance = 30.4 },
		{ "golden sun coin", chance = 28.3 },
		{ 3039, chance = 25.7 }, -- red gem
		{ 43888, chance = 20.4 }, -- closed pocket sundial
		{ "sun brooch", chance = 16.8 },
		{ "violet gem", chance = 6.28 },
		{ "demonrage sword", chance = 2.09 },
		{ "giant ruby", chance = 1.05 },
		{ "ornate crossbow", chance = 0.524 },
	},

	resists = { physical = 25, energy = -5, earth = 30, fire = 100, ice = -15, holy = -20, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 185, 550 } },
		{ element = "physical", damage = { 250, 930 }, chance = 16, range = 7, radius = 2, effect = "yellow energy", missile = "large rock", aim = "target" },
		{ element = "earth", damage = { 300, 600 }, chance = 14, length = 5, spread = 3, effect = "green rings" },
	},

	armor = 85, defense = 85, mitigation = 3.78,
	defenses = {
		{ heals = { 1000, 1652 }, chance = 12, effect = "blue magic" },
	},
})
