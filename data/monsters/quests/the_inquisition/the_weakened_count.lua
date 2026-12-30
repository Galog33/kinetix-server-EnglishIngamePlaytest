monster("The Weakened Count", {
	description = "the weakened Count",
	health = 740, experience = 450, speed = 185,
	outfit = { look = 68 },
	race = "undead",
	corpse = 6006,
	reward_boss = true,

	retarget = { every = 5, chance = 10 },

	says = { "1... 2... 2... Uh, can't concentrate." },

	loot = {
		{ 7924 }, -- ring of the count
		{ 3031, chance = 40, count = 98 }, -- gold coin
		{ "vampire shield", chance = 4.5 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 1, earth = 100, fire = -1, ["life drain"] = 100, holy = -1, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 50, 75 } },
		{ element = "life drain", damage = { 0, 100 }, every = 1, chance = 9, radius = 4, effect = "small clouds" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 50, 105 }, every = 1, chance = 25, effect = "blue magic" },
		{ invisible = 10, every = 3, chance = 30, effect = "blue magic" },
	},
})
