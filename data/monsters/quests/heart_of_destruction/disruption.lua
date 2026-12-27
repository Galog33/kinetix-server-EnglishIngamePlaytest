monster("Disruption", {
	health = 12000, experience = 398, speed = 170,
	outfit = { item = 22761 },
	race = "venom",
	pushes_creatures = false,

	retarget = { every = 4, chance = 15 },
	avoids = { "fire", "energy", "poison" },
	events = { "DisruptionTransform", "HeartMinionDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 262 } },
		{ element = "energy", damage = { 150, 300 }, chance = 25, radius = 4, effect = "energy hit", missile = "energy", aim = "target" },
	},

	armor = 100, defense = 100,
})
