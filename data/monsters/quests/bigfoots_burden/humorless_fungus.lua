monster("Humorless Fungus", {
	health = 1600, experience = 0, speed = 115,
	outfit = { look = 517 },
	race = "venom",
	corpse = 16083,

	distance = 4,

	says = { "Munch munch munch!", "Chatter" },

	resists = { energy = 15, earth = 100, fire = 5, ice = 15, holy = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 475 } },
		{ element = "earth", damage = { 40, 197 }, chance = 10, range = 7, effect = "small plants", missile = "small earth" },
		{ element = "ice", damage = { 0, 525 }, chance = 10, range = 7, effect = "ice area", missile = "snowball" },
		{ over_time = { condition = "poison", total = { 400, 640 }, every = 2 }, chance = 10, range = 7, radius = 3, effect = "poison hit" },
	},

	defenses = {
		{ heals = { 0, 230 }, chance = 5, effect = "blue magic" },
		{ invisible = 10, chance = 5, effect = "blue magic" },
	},
})
