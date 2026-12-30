-- ASSUMED(15.40): armor, mitigation and how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Greedweaver", {
	health = 4500, experience = 4500, speed = 185,
	outfit = { look = 1999 },
	race = "ink",
	corpse = 55886,

	bestiary = {
		number = 2900, class = "elemental", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Greed Dimension.",
	},

	says = { "TAP-TAP-TAP", "WHAT I CATCH, I KEEP", "NOTHING ESCAPES MY GRASP!", "MORE TREASURE FOR MY WEB!" },

	loot = {
		{ 3035, count = { 5, 10 } }, -- platinum coin
		{ "small emerald", chance = 14.25 },
		{ "small topaz", chance = 7.65 },
		{ "greed gland", chance = 5.1 },
		{ "almost a treasure", chance = 4.52 },
		{ "blue gem", chance = 1.27 },
		{ 3052, chance = 0.7 }, -- life ring
		{ "ornate crossbow", chance = 0.46 },
		{ "leviathan's amulet", chance = 0.23 },
		{ "spider silk", chance = 0.12 },
	},

	resists = { physical = -5, energy = -10, earth = 25, fire = 25, ice = -15, holy = 35, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "ice", damage = { 0, 500 }, chance = 100, range = 1, effect = "ice attack" },
		{ element = "ice", damage = { 200, 210 }, chance = 20, range = 7, effect = "ice attack", missile = "snowball" },
		{ element = "ice", damage = { 220, 240 }, chance = 18, range = 7, radius = 2, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "holy", damage = { 350, 550 }, chance = 10, radius = 1, effect = "holy area" },
		{ element = "physical", damage = { 390, 410 }, chance = 12, length = 5, spread = 3, effect = "small clouds" },
		{ element = "physical", damage = { 390, 410 }, chance = 12, radius = 1, effect = "stones" },
	},

	armor = 48, defense = 48, mitigation = 1.65,
})
