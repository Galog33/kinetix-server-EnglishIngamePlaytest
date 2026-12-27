monster("Enraged White Deer", {
	health = 255, experience = 165, speed = 105,
	outfit = { look = 400 },
	corpse = 12524,
	illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },
	events = { "WhiteDeerScoutsDeath" },

	says = { "*wheeze*", "ROOOAAARR!!", "*sniff*", "*bell*" },

	loot = {
		{ "ham", chance = 19.85, count = 3 },
		{ "white deer antlers", chance = 19.52 },
		{ "white deer skin", chance = 20.28 },
	},

	attacks = {
		{ "melee", damage = { 0, 45 } },
	},

	armor = 15, defense = 15,
	defenses = {
		{ heals = { 10, 40 }, every = 4, chance = 15, effect = "blue magic" },
	},
})
