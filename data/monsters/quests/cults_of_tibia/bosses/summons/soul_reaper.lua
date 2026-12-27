monster("Soul Reaper", {
	health = 3500, experience = 2200, speed = 145,
	outfit = { look = 878 },
	race = "venom",
	corpse = 23553,

	retarget = { every = 2, chance = 20 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "energy", damage = { 200, 400 }, chance = 25, range = 6, effect = "stun", missile = "flash arrow" },
		{ element = "life drain", damage = { 150, 350 }, chance = 20, radius = 5, effect = "red magic" },
		{ "breach brood reducer", chance = 20 },
	},

	armor = 52, defense = 52,
})
