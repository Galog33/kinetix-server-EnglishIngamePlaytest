monster("The Distorted Astral Source", {
	description = "The Distorted Astral Source",
	health = 10000000, experience = 3000, speed = 0,
	outfit = { item = 24229 },
	race = "venom",
	reward_boss = true,

	events = { "DistortedSource" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 330 } },
		{ element = "energy", damage = { 0, 500 }, chance = 15, range = 7, radius = 6, effect = "purple energy", missile = "energy ball", aim = "target" },
		{ element = "energy", damage = { 0, 500 }, chance = 15, range = 7, radius = 6, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 0, 400 }, chance = 15, length = 5, effect = "energy hit" },
		{ element = "mana drain", damage = { 200, 400 }, chance = 25, radius = 5, effect = "blue magic" },
	},

	armor = 55, defense = 55,
	defenses = {
		{ heals = { 1000, 1300 }, chance = 17 },
	},
})
