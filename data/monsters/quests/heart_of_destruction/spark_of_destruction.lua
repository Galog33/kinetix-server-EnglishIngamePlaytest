monster("Spark of Destruction", {
	health = 3900, experience = 0, speed = 175,
	outfit = { look = 879 },
	race = "venom",

	retarget = { every = 3, chance = 15 },

	resists = { energy = 80, fire = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 436 } },
		{ element = "energy", damage = { 180, 400 }, chance = 20, range = 5, radius = 5, effect = "purple energy", missile = "energy ball", aim = "target" },
		{ "reality reaver wave", damage = { 100, 400 }, chance = 20 },
		-- energy damage
		{ over_time = { condition = "energy", total = { 400, 800 }, every = 2 }, chance = 20, radius = 5, effect = "stun" },
	},

	armor = 65, defense = 65,
})
