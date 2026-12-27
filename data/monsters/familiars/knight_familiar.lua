monster("Knight familiar", {
	health = 10000, experience = 0, speed = 154,
	outfit = { look = 991 },
	race = "undead",
	mana = 1000, hostile = false, pushes_items = false, familiar = true,

	retarget = { every = 4, chance = 20 },
	distance = 4,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ "sudden death rune", damage = { 300, 350 }, chance = 17, range = 7 },
		{ element = "death", damage = { 200, 250 }, chance = 15, range = 6, radius = 2, effect = "death area", aim = "target" },
		{ element = "death", damage = { 180, 250 }, every = 3, chance = 25, range = 5, radius = 3, effect = "death area", aim = "target" },
		{ element = "ice", damage = { 180, 250 }, every = 3, chance = 25, range = 5, radius = 3, effect = "ice area", aim = "target" },
		{ element = "ice", damage = { 200, 250 }, chance = 15, range = 6, radius = 2, effect = "ice tornado", aim = "target" },
		{ "ice strike", damage = { 300, 350 }, chance = 17, range = 5 },
	},

	armor = 55, defense = 55,
	defenses = {
		{ heals = 300, chance = 75, effect = "green magic" },
	},
})
