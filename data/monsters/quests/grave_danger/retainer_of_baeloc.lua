monster("Retainer of Baeloc", {
	description = "a retainer of Baeloc",
	health = 10000, experience = 0, speed = 85,
	outfit = { look = 100 },
	race = "undead",
	mana = 580,

	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 140 } },
		{ element = "life drain", damage = { 180, 235 }, chance = 15, range = 1 },
	},

	armor = 25, defense = 25,
})
