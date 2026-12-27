monster("Young Troll", {
	health = 30, experience = 12, speed = 58,
	outfit = { look = 15 },
	corpse = 5960,
	pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Hmmm, dogs", "Gruntz!" },

	loot = {
		{ 3003, chance = 10 }, -- rope
		{ "gold coin", chance = 58, count = 12 },
		{ "meat", chance = 14 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 10 } },
	},

	armor = 2, defense = 2,
})
