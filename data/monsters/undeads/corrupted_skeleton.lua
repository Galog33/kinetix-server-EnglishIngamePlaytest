-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Corrupted Skeleton", {
	health = 45, experience = 34, speed = 65,
	outfit = { look = 298 },
	race = "undead",
	corpse = 5972,
	illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2709, class = "undead", kills = { 10, 100, 250 }, points = 5, stars = 1, occurrence = "uncommon",
		places = "Corrupted Mines, Yalahar Cemetery Quarter.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "Clirr!", "Srng!" },

	loot = {
		{ 3031, count = 15 }, -- gold coin
		{ "health potion", chance = 25.68 },
		{ "white mushroom", chance = 14.58, count = 2 },
		{ "bone club", chance = 4.67 },
		{ 21470, chance = 3.93, count = 14 }, -- simple arrow
		{ 3115, chance = 2.25 }, -- bone
		{ "soldier helmet", chance = 0.82 },
		{ "ranger's cloak", chance = 0.49 },
		{ "magician's robe", chance = 0.25 },
		{ "plain monk robe", chance = 0.12 },
		{ "stone skin amulet", chance = 0.08 },
	},

	resists = { fire = -10, ice = -10, holy = -25, death = 10 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
	},

	armor = 0, defense = 5, mitigation = 0.04,
})
