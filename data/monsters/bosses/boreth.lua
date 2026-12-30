-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Zevelon Duskbringer.
monster("Boreth", {
	description = "Boreth",
	health = 1400, experience = 1800, speed = 155,
	outfit = { look = 287, addons = 2 },
	race = "undead",
	corpse = 8109,
	prey = false,

	boss = { number = 479, rank = "bane" },

	says = {
		"I'll water my plants with your blood!",
	},

	loot = {
		{ "gold coin", count = 100 },
		{ "blood preservation", chance = 86.4 },
		{ "strong health potion", chance = 21.1 },
		{ 3098, chance = 11 }, -- ring of healing
		{ "platinum coin", chance = 9.75, count = 5 },
		{ "black pearl", chance = 2.01 },
		{ "vampire shield", chance = 1.08 },
		{ "dreaded cleaver", chance = 0.619 },
		{ "hibiscus dress", chance = 0.155 },
	},

	resists = { physical = 50, earth = 100, fire = -10, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "life drain", damage = { 100, 200 }, chance = 15, range = 7, effect = "blood", missile = "sudden death" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 100, 200 }, chance = 15, effect = "blue magic" },
		{ invisible = 5, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Vampire", every = 2, chance = 20, most = 4 },
	},
})
