monster("Doctor Marrow", {
	description = "Doctor Marrow",
	health = 120000, experience = 0, speed = 180,
	outfit = { look = 1611, head = 57, feet = 95 },
	corpse = 18074,
	reward_boss = true,

	prefers = { nearest = 60, weakest = 30, most_harmful = 10 },
	critical = 10,

	says = { "You can't stop the future!" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 2800 } },
		{ element = "life drain", damage = { 50, 2800 }, every = 3, chance = 20, radius = 3, effect = "red magic" },
		{ "doctor marrow explosion", every = 10, chance = 25, range = 1 },
		{ "root", every = 4, chance = 10 },
		{ frightens = 6, every = 3.5, chance = 10 },
	},

	armor = 59, defense = 54, mitigation = 5.9,
	defenses = {
		{ heals = { 900, 2400 }, chance = 25, effect = "blue magic" },
	},
})
