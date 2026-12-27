monster("Fox", {
	health = 22, experience = 15, speed = 85,
	outfit = { look = 1029 },
	corpse = 27517,
	illusionable = true,

	bestiary = {
		number = 1548, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "South-west of Edron, possibly other places.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "Yip! Yip!", "Grrrrrrr" },

	loot = {
		{ 3577, chance = 49.32 }, -- meat
		{ "fox paw", chance = 1.35 },
	},

	resists = { earth = 5, fire = -5, holy = 30 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5 } },
	},

	armor = 20, defense = 20,
})
