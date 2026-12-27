monster("Snail Slime", {
	health = 4500, experience = 0, speed = 90,
	outfit = { look = 19 },
	race = "venom",
	pushes_creatures = false,

	events = { "SnailSlimeDeath", "SnailSlimeThink" },

	resists = { energy = -1, fire = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
	},

	armor = 15, defense = 15,
})
