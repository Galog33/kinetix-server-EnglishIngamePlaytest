monster("Sorcerer familiar", {
	health = 20000, experience = 0, speed = 154,
	outfit = { look = 994 },
	race = "undead",
	mana = 3000, hostile = false, pushes_items = false, familiar = true,

	retarget = { every = 4, chance = 20 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 280 } },
		{ element = "life drain", damage = { 90, 150 }, chance = 25, length = 2, effect = "red magic" },
		{ element = "energy", damage = { 190, 210 }, chance = 25, length = 2, effect = "energy hit" },
		{ "summon challenge", chance = 40 },
	},

	armor = 55, defense = 55,
	defenses = {
		{ heals = 600, chance = 75, effect = "green magic" },
	},
})
