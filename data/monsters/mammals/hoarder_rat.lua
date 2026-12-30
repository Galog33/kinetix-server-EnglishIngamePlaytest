-- ASSUMED(15.40): armor, mitigation and how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Hoarder Rat", {
	health = 4000, experience = 4400, speed = 115,
	outfit = { look = 1995 },
	corpse = 55888,

	bestiary = {
		number = 2898, class = "mammal", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Rattica.",
	},

	loot = {
		{ 3035, count = { 5, 9 } }, -- platinum coin
		{ "rat teeth", chance = 5.32 },
		{ "rat ears", chance = 5.18 },
		{ "catnip", chance = 3.92 },
		{ 6299, chance = 2.66 }, -- death ring
		{ "hoarder claw", chance = 2.24 },
		{ 3049, chance = 1.54 }, -- stealth ring
		{ "wand of defiance", chance = 1.26 },
		{ 3050, chance = 1.12 }, -- power ring
		{ 3053, chance = 0.84 }, -- time ring
		{ "spellbook of warding", chance = 0.7 },
		{ 23529, chance = 0.28 }, -- ring of blue plasma
		{ 23531, chance = 0.14 }, -- ring of green plasma
		{ 50150, chance = 0.14 }, -- ring of orange plasma
	},

	resists = { physical = -10, earth = -10, ice = 25, holy = 25, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "physical", damage = { 200, 420 }, chance = 16, length = 4, spread = 3, effect = "big scratch" },
		{ element = "death", damage = { 180, 400 }, chance = 14, radius = 3, effect = "death area" },
	},

	armor = 40, defense = 40, mitigation = 1.65,
})
