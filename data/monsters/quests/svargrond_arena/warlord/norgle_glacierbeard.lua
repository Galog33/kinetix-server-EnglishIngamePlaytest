monster("Norgle Glacierbeard", {
	description = "Norgle Glacierbeard",
	health = 4280, experience = 2100, speed = 97,
	outfit = { look = 257 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "energy", "poison" },

	says = { "I'll extinguish you warmbloods.", "Far too hot.", "Revenge is sweetest when served cold." },
	shouts = { "REVENGE!", "DISGUSTING WARMBLOODS!" },

	resists = { energy = -10, ice = 100, death = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 225 } },
	},

	armor = 25, defense = 27,
})
