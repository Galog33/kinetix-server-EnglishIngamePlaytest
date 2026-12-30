-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Elder Forest Fury", {
	health = 670, experience = 480, speed = 120,
	outfit = { look = 569 },
	corpse = 19042,
	illusionable = true, prey = false,

	bestiary = {
		number = 1157, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Dryad Gardens (on the hills).",
	},

	distance = 4,

	loot = {
		{ 3031, chance = 88.48, count = 68 }, -- gold coin
		{ 3446, chance = 47.22, count = 15 }, -- bolt
		{ "meat", chance = 24.33, count = 2 },
		{ "venison", chance = 19.91 },
		{ 7363, chance = 15.33, count = 5 }, -- piercing bolt
		{ "elven hoof", chance = 11.98 },
		{ "hunting spear", chance = 7.25, count = 2 },
		{ "crossbow", chance = 3.36 },
		{ "small emerald", chance = 3.13 },
		{ "raspberry", chance = 0.99, count = 3 },
		{ "terra rod", chance = 0.38 },
		{ "bullseye potion", chance = 0.31 },
		{ "elvish bow", chance = 0.15 },
	},

	resists = { fire = -5, holy = 10, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 53 } },
		{ over_time = { condition = "poison", total = 100, every = 4 }, chance = 20, range = 7, missile = "poison" },
		{ element = "earth", damage = { 40, 100 }, chance = 20, range = 7, radius = 1, effect = "small plants", missile = "small earth", aim = "target" },
		{ "forest fury skill reducer", chance = 20, range = 5 },
	},

	armor = 25, defense = 25, mitigation = 1.44,
})
