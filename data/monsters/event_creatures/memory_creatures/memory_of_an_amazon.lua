monster("Memory of an Amazon", {
	health = 3600, experience = 1480, speed = 86,
	outfit = { look = 137, head = 113, body = 120, legs = 95, feet = 115 },
	corpse = 18042,
	pushes_creatures = false,

	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ "dagger", chance = 80 },
		{ 3114, chance = 80, count = 2 }, -- skull
		{ "gold coin", chance = 40, count = 20 },
		{ "brown bread", chance = 30 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 45 } },
		{ element = "physical", damage = { 0, 40 }, chance = 15, range = 5, missile = "throwing knife" },
	},

	armor = 10, defense = 10, mitigation = 1.1,
})
