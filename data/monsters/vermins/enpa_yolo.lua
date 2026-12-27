monster("Enpa Yolo", {
	health = 65, experience = 0, speed = 58,
	outfit = { look = 26 },
	corpse = 5967,
	mana = 305, convinceable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	steady = 70,
	avoids = { "fire", "energy", "poison" },

	attacks = {
		{ "melee", damage = { 0, 40 } },
	},

	armor = 8, defense = 10, mitigation = 0.28,
})
