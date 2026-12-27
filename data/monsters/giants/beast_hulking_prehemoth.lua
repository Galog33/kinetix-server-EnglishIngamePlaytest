monster("Beast Hulking Prehemoth", {
	health = 20700, experience = 0, speed = 200,
	outfit = { look = 1553, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },

	prefers = { nearest = 100 },

	says = { "The Moon Goddess is ashamed of you!" },

	resists = { physical = 20, energy = -5, earth = -5, fire = 10, ice = 10, holy = -20, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 455 } },
		{ element = "physical", damage = { 300, 400 }, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 84, defense = 84,
})
