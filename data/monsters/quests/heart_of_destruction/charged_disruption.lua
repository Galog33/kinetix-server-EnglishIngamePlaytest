monster("Charged Disruption", {
	health = 128000, experience = 400, speed = 180,
	outfit = { item = 1949 },
	race = "venom",
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 4, chance = 15 },
	avoids = { "fire", "energy", "poison" },
	events = { "ChargedDisruptionTransform", "HeartMinionDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 636 } },
		{ element = "energy", damage = { 150, 500 }, chance = 25, radius = 4, effect = "energy hit", missile = "energy", aim = "target" },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = { 0, 311 }, chance = 20, effect = "blue magic" },
	},
})
