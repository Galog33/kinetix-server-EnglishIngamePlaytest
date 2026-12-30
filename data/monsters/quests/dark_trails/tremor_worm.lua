monster("Tremor Worm", {
	health = 125000, experience = 80000, speed = 85,
	outfit = { look = 295 },

	retarget = false,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 75, count = { 100, 100 } }, -- ASSUMED(15.40): the chance
		{ "glooth bag", chance = 55, count = 3 }, -- ASSUMED(15.40): the chance
		{ 3035, chance = 33, count = 5 }, -- platinum coin
		{ "great spirit potion", chance = 21 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15, count = { 10, 10 } }, -- ASSUMED(15.40): the chance
		{ 239, chance = 10 }, -- great health potion
		{ 238, chance = 10 }, -- great mana potion
		{ "red crystal fragment", chance = 7.6 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.1 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 6.9, count = { 5, 5 } }, -- ASSUMED(15.40): the chance
		{ "green crystal shard", chance = 6.2 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ "cyan crystal fragment", chance = 6 }, -- ASSUMED(15.40): the chance
		{ "violet crystal shard", chance = 5.6, count = 2 }, -- ASSUMED(15.40): the chance
		{ "yellow gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "green crystal fragment", chance = 4.8 }, -- ASSUMED(15.40): the chance
		{ 3098, chance = 3 }, -- ring of healing. ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "underworld rod", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ 3053, chance = 1.5 }, -- time ring. ASSUMED(15.40): the chance
		{ "glooth glider crank", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "glooth cape", chance = 0.6 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 75, energy = 75, earth = 75, fire = 75, ["life drain"] = 75, ["mana drain"] = 75, drown = 75, ice = 75, holy = 75, death = 75 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 100, defense = 100,
})
