monster("Soul Scourge", {
	health = 10000, experience = 0, speed = 90,
	outfit = { look = 300 },
	race = "undead",

	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 }, chance = 80 },
		{ element = "death", damage = { 300, 500 }, every = 3.5, chance = 20, range = 5, missile = "sudden death" },
	},

	armor = 45, defense = 45,
})
