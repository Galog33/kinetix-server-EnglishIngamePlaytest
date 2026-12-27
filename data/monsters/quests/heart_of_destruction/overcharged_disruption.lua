monster("Overcharged Disruption", {
	health = 128000, experience = 400, speed = 190,
	outfit = { item = 1959 },
	race = "venom",
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 4, chance = 15 },
	events = { "HeartMinionDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 741 } },
		{ element = "energy", damage = { 300, 600 }, chance = 25, radius = 4, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "physical", damage = 0, chance = 20, radius = 7, effect = "poff" },
	},

	armor = 100, defense = 100,
})
