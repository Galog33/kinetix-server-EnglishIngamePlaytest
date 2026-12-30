monster("Elvira Hammerthrust", {
	description = "Elvira Hammerthrust",
	health = 245, experience = 165, speed = 103,
	outfit = { look = 70 },
	corpse = 6013,
	illusionable = true,

	boss = { number = 766, rank = "nemesis" },

	prefers = { nearest = 70, most_harmful = 20, random = 10 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"Didn't think a dwarf girl could be so pretty and strong at the same time, did you?",
		"Hail no one except for me!",
		"You won't get this bag, I worked hard for this!",
		"Keep your hands off!",
		"How did you find us?!",
	},

	loot = {
		{ "bag with stolen gold" },
		{ "platinum coin", chance = 75, count = 100 },
	},

	resists = { physical = 20, earth = 20, fire = -5, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 140 } },
	},

	armor = 15, defense = 30, mitigation = 1.63,
})
