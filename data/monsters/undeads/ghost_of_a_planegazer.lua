-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Ghost.
monster("Ghost of a Planegazer", {
	description = "a ghost of a planegazer",
	health = 1450, experience = 1100, speed = 80,
	outfit = { look = 48 },
	race = "undead",
	corpse = 5993,
	prey = false,

	avoids = { "fire" },

	loot = {
		{ "gold coin", count = 172 },
		{ "strong mana potion", chance = 25.5 },
		{ "great mana potion", chance = 12.8 },
		{ "platinum coin", chance = 4.26 },
		{ 3052, chance = 2.13 }, -- life ring
		{ "small amethyst", chance = 2.13, count = 2 },
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 90, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "fire", damage = { 135, 185 }, chance = 20, range = 7, effect = "fire area", missile = "fire" },
	},

	armor = 10, defense = 10, mitigation = 0.8,
})
