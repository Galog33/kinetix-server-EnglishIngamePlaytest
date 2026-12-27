monster("Freed Soul", {
	description = "a Freed Soul",
	health = 50000, experience = 0, speed = 90,
	outfit = { look = 294 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 5, chance = 100 },
	steady = 95,

	says = {
		"Free at last! Free to take revenge on our captor! ",
		" We will make the despoiler of souls suffer!",
		"We will have our revenge on the despoiler!",
		"Now the despoiler will pay!",
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "freed soul spell" },
	},

	armor = 50, defense = 50,
})
