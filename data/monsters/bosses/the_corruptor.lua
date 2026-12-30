-- ASSUMED(15.40): how it attacks, its speed, armor, like the Betrayed Wraith.
monster("The Corruptor", {
	description = "The Corruptor",
	health = 100, experience = 170, speed = 90,
	outfit = { look = 233 },
	race = "undead",
	corpse = 6315,
	prey = false,

	says = {
		"Glonk!",
		"Let me corrupt you!",
	},

	loot = {
		{ "gold coin", count = 50 },
		{ "mana potion", chance = 32.3, count = 3 },
		{ "health potion", chance = 30.1, count = 4 },
		{ "white mushroom", chance = 15.8, count = 4 },
		{ "bone sword", chance = 10.5 },
		{ "longsword", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "magician's robe", chance = 5.19 },
		{ 51760, chance = 3.25 }, -- refined bow
		{ "snakebite rod", chance = 3.01 },
		{ "wand of vortex", chance = 2.6 },
		{ "ranger's cloak", chance = 2.26 },
		{ "brass armor", chance = 1.95 },
		{ "harmony amulet", chance = 1.5 },
		{ "simple jo staff", chance = 1.5 },
		{ "soldier helmet", chance = 1.3 },
	},

	resists = { energy = 10, earth = 100, fire = 100, ice = 50, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 25 } },
	},

	armor = 5, defense = 5, mitigation = 2.31,
})
