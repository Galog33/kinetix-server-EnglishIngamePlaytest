-- As it is since Newhaven came, in the 15.12.
-- ASSUMED(15.40): how often it throws.
monster("Muglex Clan Footman", {
	health = 30, experience = 24, speed = 60,
	outfit = { look = 61 },
	corpse = 6002,
	illusionable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 1067, class = "humanoid", kills = { 10, 100, 250 }, points = 5, stars = 1, occurrence = "uncommon",
		places = "Dawnport, Muglex Clan Camp on Newhaven.",
	},
	prey = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Take that!", "Hiyahh!!" },

	loot = {
		{ 3031, count = 14 }, -- gold coin
		{ "health potion", chance = 18.6 },
		{ 3578, chance = 13.9 }, -- fish
		{ 21470, chance = 6.7, count = 14 }, -- simple arrow
		{ "poison arrow", chance = 6.3, count = 4 },
		{ 1781, chance = 5.9 }, -- small stone
		{ "brass legs", chance = 0.79 },
		{ "ranger's cloak", chance = 0.53 },
		{ 3059, chance = 0.26 }, -- spellbook
		{ "axe", chance = 0.11 },
		{ "plain monk robe", chance = 0.11 },
	},

	resists = { earth = -10, holy = 20, death = -10 },
	attacks = {
		{ "melee", damage = { 0, 8 } },
		{ element = "physical", damage = { 0, 10 }, chance = 8, range = 7, missile = "spear" },
	},

	armor = 0, defense = 4, mitigation = 0.04,
})
