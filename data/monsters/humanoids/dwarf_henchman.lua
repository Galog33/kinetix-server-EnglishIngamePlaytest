monster("Dwarf Henchman", {
	health = 350, experience = 15, speed = 105,
	outfit = { look = 160, head = 115, body = 77, legs = 93, feet = 114 },
	corpse = 6007,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 379, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Kazordoon Underground",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"This place is for our eyes only!",
		"We will live and let you die!",
		"I will die another day!",
		"We have license to kill!",
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		--drown
		--envenom
	},

	armor = 16, defense = 10, mitigation = 0.64,
})
