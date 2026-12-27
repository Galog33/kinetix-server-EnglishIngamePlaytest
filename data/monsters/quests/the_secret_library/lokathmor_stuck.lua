monster("Lokathmor Stuck", {
	description = "Lokathmor",
	health = 300000, experience = 0, speed = 0,
	outfit = { look = 1062, head = 22, body = 22, legs = 79, feet = 97 },
	corpse = 29325,

	retarget = { every = 2, chance = 4 },
	prefers = {},
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 150, attack = 250 },
		{ element = "life drain", damage = { 2500, 2800 }, chance = 8, range = 7, radius = 5, effect = "blood", missile = "whirling axe", aim = "target" },
		{ element = "death", damage = { 1500, 1900 }, every = 1, chance = 8, radius = 9, effect = "death area" },
		-- poison
		{ over_time = { condition = "poison", total = { 2000, 2500 }, every = 5 }, every = 5, chance = 18, effect = "poison hit" },
		{ element = "earth", damage = { 255, 1000 }, every = 1, chance = 20, range = 7, radius = 6, effect = "energy loss" },
		{ element = "physical", damage = { 170, 200 }, chance = 8, range = 7, effect = "explosion", missile = "whirling axe" },
	},

	armor = 10, defense = 5,
})
