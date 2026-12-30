-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Stone Golem.
monster("Museum Stone Golem", {
	description = "a museum stone golem",
	health = 270, experience = 160, speed = 90,
	outfit = { look = 67 },
	race = "undead",
	corpse = 6005,
	prey = false,

	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", count = 24 },
		{ "small stone", chance = 5.71 },
		{ 3050, chance = 5.71 }, -- power ring
		{ "iron ore", chance = 2.86 },
	},

	resists = { physical = 10, energy = 15, earth = 100, fire = 20, ice = -10, death = 20 },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 30, defense = 30, mitigation = 1.01,
})
