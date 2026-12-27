monster("Rage of Mazoran", {
	description = "a Rage of Mazoran",
	health = 4500, experience = 0, speed = 165,
	outfit = { look = 243 },
	race = "fire",
	corpse = 6323,

	retarget = { every = 2, chance = 10 },

	resists = { energy = 20, fire = 100, ice = -25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 120, attack = 80 },
		{ leaves = "fire field", chance = 11, range = 7, radius = 3, effect = "burning" },
		{ element = "fire", damage = { 390, 1500 }, chance = 9, length = 8, spread = 3, effect = "fire attack" },
		{ element = "fire", damage = { 65, 330 }, chance = 12, range = 7, radius = 3, effect = "burning" },
		{ "hellfire fighter soulfire", chance = 10 },
	},

	armor = 25, defense = 25,
})
