-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Hive Overseer.
monster("Maw", {
	description = "Maw",
	health = 8200, experience = 6500, speed = 115,
	outfit = { look = 458 },
	race = "venom",
	corpse = 13937,
	prey = false,

	boss = { number = 857, rank = "bane" },

	distance = 4,

	says = {
		"Kropp!",
		"Zopp!",
	},

	loot = {
		{ "kollos shell" },
		{ "compound eye" },
		{ "gold coin", count = 144 },
		{ "platinum coin", chance = 84, count = 6 },
		{ "great mana potion", chance = 66.7, count = 2 },
		{ "ultimate health potion", chance = 33.3 },
		{ "small ruby", chance = 30.9, count = 4 },
		{ "black pearl", chance = 30.9, count = 4 },
		{ 3039, chance = 23.5 }, -- red gem
		{ "gooey mass", chance = 18.5, count = 2 },
		{ "gold ingot", chance = 7.41 },
		{ 281, chance = 7.41 }, -- giant shimmering pearl
		{ "hive bow", chance = 1.23 },
	},

	resists = { physical = 60, energy = 50, earth = 100, fire = 50, ice = 50, holy = 10, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 500, 700 }, chance = 12, length = 4, effect = "groundshaker" },
		{ element = "physical", damage = { 175, 300 }, chance = 18, range = 7, effect = "explosion hit", missile = "large rock" },
	},

	armor = 57, defense = 57, mitigation = 3.82,
	defenses = {
		{ heals = { 5, 15 }, chance = 40, effect = "blue magic" },
		{ heals = { 500, 600 }, chance = 6, effect = "blue magic" },
	},
})
