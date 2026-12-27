monster("The Frog Prince", {
	description = "The Frog Prince",
	health = 55, experience = 1, speed = 115,
	outfit = { look = 224, head = 69, body = 66, legs = 69, feet = 66 },
	race = "venom",
	corpse = 6079,
	reward_boss = true, pushes_items = false, pushes_creatures = false,

	boss = { number = 420, rank = "nemesis" },

	retarget = { every = 5, chance = 20 },
	avoids = { "fire", "energy", "poison" },

	says = { "Don't Kill me!!!", "Have mercy!", "Perhaps a kiss might release me!" },

	resists = { physical = 98, energy = 90, earth = 80, fire = 90, ice = 90 },

	attacks = {
		{ "melee", skill = 10, attack = 1 },
	},

	armor = 3, defense = 2,
})
