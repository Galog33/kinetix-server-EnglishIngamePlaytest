monster("Greater Canopic Jar", {
	health = 7000, experience = 0, speed = 0,
	outfit = { look = 599 },
	race = "undead",
	pushes_items = false, pushes_creatures = false, hides_health = true,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },

	immune = { "paralysis", "outfit", "invisibility" },

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 1000, 1500 }, chance = 50, radius = 7, effect = "green magic" },
	},

	summons = {
		most = 1,
		{ "Elder Mummy", chance = 20 },
	},
})
