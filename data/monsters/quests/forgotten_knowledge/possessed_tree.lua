monster("Possessed Tree", {
	health = 2500, experience = 1300, speed = 0,
	outfit = { look = 310 },
	race = "undead",

	retarget = false,
	events = { "PossessedTree" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 162 } },
		{ "haunted treeling paralyze", chance = 10 },
		{ element = "earth", damage = { 0, 86 }, chance = 9, range = 4, radius = 4, effect = "poison hit", missile = "poison", aim = "target" },
	},

	armor = 50, defense = 55, mitigation = 0.91,
})
