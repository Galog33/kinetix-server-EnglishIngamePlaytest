monster("Ungreez", {
	description = "Ungreez",
	health = 8200, experience = 500, speed = 120,
	outfit = { look = 35 },
	corpse = 5995,

	retarget = { every = 5, chance = 8 },
	events = { "UngreezDeath" },

	says = { "I teach you that even heroes can die!", "You will die begging like the others did!" },

	loot = {
		{ 3031, chance = 21, count = 90 }, -- gold coin
		{ 3731, chance = 10, count = 6 }, -- fire mushroom
		{ 238, chance = 20 }, -- great mana potion
		{ 239, chance = 20 }, -- great health potion
	},

	resists = { physical = 30, energy = 55, earth = 60, fire = 100, ice = -5, holy = -5, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 120 },
		{ element = "mana drain", damage = { 0, 110 }, chance = 13, range = 7, missile = "sudden death" },
		{ element = "fire", damage = { 150, 250 }, every = 1, chance = 14, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "energy", damage = { 200, 400 }, chance = 18, effect = "purple energy", missile = "energy" },
		{ element = "energy", damage = { 300, 380 }, every = 1, chance = 12, length = 8, effect = "purple energy" },
	},

	armor = 55, defense = 55,
	defenses = {
		{ heals = { 90, 150 }, chance = 15, effect = "blue magic" },
	},
})
