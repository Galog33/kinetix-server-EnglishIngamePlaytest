monster("Dread Minion", {
	health = 4500, experience = 0, speed = 185,
	outfit = { look = 882 },
	race = "undead",
	corpse = 23557,
	pushes_creatures = false,

	retarget = { every = 20, chance = 20 },
	steady = 85,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 30, attack = 50 },
		{ element = "mana drain", damage = { 100, 400 }, chance = 20, range = 6, radius = 4, effect = "energy loss", aim = "target" },
		{ element = "energy", damage = { 100, 220 }, chance = 20, range = 6, radius = 4, effect = "purple energy", missile = "energy", aim = "target" },
	},

	armor = 25, defense = 25,
	defenses = {
		{ heals = { 90, 150 }, chance = 15, effect = "blue magic" },
	},
})
