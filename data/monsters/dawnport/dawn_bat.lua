monster("Dawn Bat", {
	health = 30, experience = 10, speed = 100,
	outfit = { look = 122 },
	corpse = 6053,
	mana = 250, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 3,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 5.12, count = 3 },
	},

	resists = { earth = -10 },

	attacks = {
		{ "melee", damage = { 0, 8 } },
	},

	armor = 1, defense = 5,
})
