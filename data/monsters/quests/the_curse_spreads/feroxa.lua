monster("Feroxa", {
	description = "Feroxa",
	health = 100000, experience = 0, speed = 175,
	outfit = { look = 158, head = 57, body = 76, legs = 77, feet = 57 },

	boss = { number = 1149, rank = "nemesis" },

	retarget = { every = 2, chance = 2 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },
	events = { "FeroxaTransform" },

	resists = { physical = 30, energy = 30, earth = 30, fire = 30, ice = 30, holy = 30, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1400, 1800 } },
		{ element = "death", damage = { 700, 1250 }, chance = 20, radius = 6, effect = "death area" },
		{ element = "mana drain", damage = { 700, 1250 }, chance = 20, radius = 5, effect = "ice tornado", aim = "target" },
		{ element = "earth", damage = { 700, 1250 }, chance = 20, range = 6, effect = "explosion", missile = "arrow" },
	},

	armor = 50, defense = 55,
	defenses = {
		{ hastens = { by = 1.25, lasts = 10 }, chance = 12, effect = "thunder" },
		{ "feroxa summon", chance = 20 },
	},
})
