monster("Angry Adventurer", {
	health = 65, experience = 50, speed = 97,
	outfit = { look = 129, head = 92, body = 15, legs = 92, feet = 82 },
	corpse = 18034,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 25 } },
	},

	armor = 15, defense = 15, mitigation = 0.56,
})
