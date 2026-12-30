monster("Mechanical Fighter", {
	health = 420, experience = 255, speed = 100,
	outfit = { look = 102 },
	race = "undead",
	corpse = 3138,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy" },

	loot = {
		{ 4849, chance = 87.46 }, -- wooden trash
	},

	resists = { energy = 50, earth = 100, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
	},

	armor = 199, defense = 199, mitigation = 0.88,
})
