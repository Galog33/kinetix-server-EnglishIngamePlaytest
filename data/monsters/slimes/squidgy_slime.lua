monster("Squidgy Slime", {
	health = 150, experience = 55, speed = 60,
	outfit = { look = 19 },
	race = "venom",
	corpse = 2127,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 20, class = "slime", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "Horestis Tomb during one of the states of The Mummys Curse World Change.",
	},

	avoids = { "fire", "energy" },

	says = { "Blubb" },

	resists = { energy = -10, earth = 100, fire = -10, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 45, attack = 40 },
	},

	armor = 3, defense = 15, mitigation = 0.25,

	summons = {
		most = 3,
		{ "Squidgy Slime", chance = 10 },
	},
})
