monster("Damage Resonance", {
	description = "Damage Resonance",
	health = 11000, experience = 560, speed = 250,
	outfit = { item = 22761 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 2, chance = 40 },
	distance = 3,
	avoids = { "energy", "poison" },
	events = { "HeartMinionDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 200 }, chance = 25, range = 4, missile = "infernal bolt" },
		{ element = "physical", damage = { 0, 200 }, chance = 25, radius = 4, effect = "energy area", aim = "target" },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = { 150, 300 }, chance = 25, effect = "blue magic" },
	},
})
