monster("Druid familiar", {
	health = 20000, experience = 0, speed = 154,
	outfit = { look = 993 },
	race = "undead",
	mana = 3000, hostile = false, pushes_items = false, familiar = true,

	retarget = { every = 4, chance = 20 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 230, 260 }, chance = 20, range = 5, effect = "stones", missile = "earth" },
		{ element = "earth", damage = { 90, 150 }, chance = 25, length = 2, effect = "groundshaker" },
		{ "summon challenge", chance = 40 },
	},

	armor = 55, defense = 55,
	defenses = {
		{ heals = 600, chance = 75, effect = "green magic" },
	},
})
