monster("Old Bear", {
	name = "Bear",
	health = 80, experience = 23, speed = 78,
	outfit = { look = 919 },
	corpse = 5975,
	pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Grrrr", "Groar" },

	loot = {
		{ "meat", chance = 39.75, count = 5 },
		{ "ham", chance = 20, count = 2 },
	},

	resists = { ice = -10, holy = 10, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
	},

	armor = 10, defense = 10,
})
