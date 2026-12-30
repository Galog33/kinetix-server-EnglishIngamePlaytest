-- ASSUMED(15.40): how often each attack comes, its armor, like the Zevelon Duskbringer.
monster("Lersatio", {
	description = "Lersatio",
	health = 1645, experience = 2500, speed = 135,
	outfit = { look = 287, addons = 2 },
	race = "undead",
	corpse = 8109,
	prey = false,

	boss = { number = 482, rank = "bane" },

	says = {
		"The monsters in the mirrors will come eat your dreams.",
		"Your pitiful life has come to an end.",
		"One day I will see my pretty face in a mirror again.",
	},

	loot = {
		{ "gold coin", count = 100 },
		{ "blood preservation", chance = 89.6 },
		{ "strong health potion", chance = 23.7 },
		{ 3098, chance = 11 }, -- ring of healing
		{ "platinum coin", chance = 9.74, count = 5 },
		{ "black pearl", chance = 1.85 },
		{ "vampire shield", chance = 0.584 },
		{ "dreaded cleaver", chance = 0.487 },
	},

	resists = { physical = 50, energy = 40, earth = 100, fire = -1, holy = -1, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 392 } },
		{ element = "physical", damage = { 0, 258 }, chance = 20, range = 7, effect = "explosion hit", missile = "sniper arrow" },
		{ element = "life drain", damage = { 80, 120 }, chance = 18, range = 7, effect = "blood", missile = "sudden death" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ invisible = 5, chance = 10, effect = "blue magic" },
		{ becomes = { monster = "Bat", lasts = 5 }, chance = 8, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Vampire", every = 2, chance = 20, most = 3 },
	},
})
