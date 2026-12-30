-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Corrupted Ghost", {
	health = 30, experience = 29, speed = 58,
	outfit = { look = 48 },
	race = "undead",
	corpse = 5993,
	illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2708, class = "undead", kills = { 10, 100, 250 }, points = 5, stars = 1, occurrence = "uncommon",
		places = "Corrupted Mines, Yalahar Cemetery Quarter.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "Boo!", "Swishh!" },

	loot = {
		{ 3031, count = 14 }, -- gold coin
		{ "health potion", chance = 20.66 },
		{ "mana potion", chance = 19.39 },
		{ "white mushroom", chance = 12.14, count = 2 },
		{ "cape", chance = 2.88 },
		{ 21351, chance = 1.97, count = 2 }, -- light stone shower rune
		{ 21352, chance = 1.92, count = 5 }, -- lightest missile rune
		{ "ranger's cloak", chance = 0.26 },
		{ "stone skin amulet", chance = 0.17 },
		{ "soldier helmet", chance = 0.13 },
		{ "magician's robe", chance = 0.09 },
		{ "plain monk robe", chance = 0.04 },
	},

	resists = { physical = 5, earth = 5, fire = -10, ice = -5, death = 10 },

	attacks = {
		{ "melee", damage = { 0, 10 } },
	},

	armor = 0, defense = 5, mitigation = 0.04,
})
