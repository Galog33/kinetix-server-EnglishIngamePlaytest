monster("Rift Fragment", {
	health = 7200, experience = 0, speed = 125,
	outfit = { item = 2122 },
	race = "venom",
	mana = 50, convinceable = true,

	retarget = { every = 2, chance = 10 },
	flees_below = 1400,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 13 },
		{ element = "drown", damage = { 260, 320 }, chance = 30, radius = 6, effect = "bubbles" },
		{ element = "drown", damage = { 160, 320 }, chance = 30, range = 6, effect = "bubbles" },
	},

	armor = 40, defense = 65,
})
