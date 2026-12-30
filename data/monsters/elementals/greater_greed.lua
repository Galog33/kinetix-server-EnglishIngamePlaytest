-- ASSUMED(15.40): speed, armor, mitigation and how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Greater Greed", {
	health = 5500, experience = 6250, speed = 180,
	outfit = { look = 2000 },
	race = "ink",
	corpse = 55885,

	bestiary = {
		number = 2901, class = "elemental", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Greed Dimension.",
	},

	loot = {
		{ 3035, count = { 2, 11 } }, -- platinum coin
		{ "small sapphire", chance = 10.77 },
		{ "virulent pustule", chance = 8.57 },
		{ "small diamond", chance = 6.81 },
		{ "glacial rod", chance = 3.3 },
		{ "glacier amulet", chance = 2.42 },
		{ "condensed greed", chance = 1.54 },
		{ "pact of greed", chance = 0.88 },
		{ "white gem", chance = 0.66 },
	},

	resists = { physical = -5, energy = -15, earth = 25, fire = 25, ice = -10, holy = 35, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "energy", damage = { 260, 520 }, chance = 16, length = 5, spread = 3, effect = "purple energy" },
		{ element = "ice", damage = { 260, 500 }, chance = 16, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "death", damage = { 250, 480 }, chance = 12, radius = 4, effect = "death area" },
	},

	armor = 55, defense = 55, mitigation = 1.82,
})
