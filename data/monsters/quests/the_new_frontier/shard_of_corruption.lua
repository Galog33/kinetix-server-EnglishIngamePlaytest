monster("Shard of Corruption", {
	description = "Shard of Corruption",
	health = 600, experience = 5, speed = 90,
	outfit = { look = 67 },
	race = "undead",
	corpse = 6005,
	reward_boss = true,

	events = { "ShardOfCorruptionDeath" },

	resists = { physical = 60, energy = 25, earth = 100, fire = 30, drown = 100, ice = 15, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "earth", damage = { 0, 115 }, chance = 10, range = 7, effect = "green rings", missile = "small earth" },
	},

	armor = 20, defense = 20,
})
