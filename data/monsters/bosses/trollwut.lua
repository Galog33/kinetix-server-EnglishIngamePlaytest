-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Mountain Troll.
monster("Trollwut", {
	description = "Trollwut",
	health = 280, experience = 250, speed = 55,
	outfit = { look = 15 },
	corpse = 5960,
	prey = false,

	avoids = { "fire", "energy", "poison" },

	says = {
		"Hrrrrngh, humans!!!",
		"FOOD FOR MY WOLVES!!!",
		"SICK'EM!!!",
	},

	loot = {
		{ "platinum coin" },
		{ "bunch of troll hair" },
		{ "studded club", chance = 9.32 },
		{ 3003, chance = 7.63 }, -- rope
	},

	resists = { physical = -15, energy = -10, earth = -10 },

	attacks = {
		{ "melee", damage = { 0, 55 } },
	},

	armor = 20, defense = 20, mitigation = 0.16,
})
