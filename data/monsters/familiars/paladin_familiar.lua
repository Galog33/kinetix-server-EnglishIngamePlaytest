monster("Paladin familiar", {
	health = 15000, experience = 0, speed = 154,
	outfit = { look = 992 },
	race = "undead",
	mana = 2000, hostile = false, pushes_items = false, familiar = true,

	retarget = { every = 4, chance = 20 },
	distance = 2,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "holy", damage = { 200, 270 }, chance = 18, range = 5, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "fire", damage = { 200, 270 }, chance = 18, range = 5, radius = 3, effect = "fire attack", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 170, 230 }, chance = 18, range = 5, radius = 5, effect = "fire attack", missile = "fire", aim = "target" },
		{ element = "holy", damage = { 170, 230 }, chance = 18, range = 5, radius = 5, effect = "holy area", missile = "holy", aim = "target" },
	},

	armor = 55, defense = 55,
	defenses = {
		{ heals = 450, chance = 75, effect = "green magic" },
	},
})
