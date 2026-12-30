monster("Twisted Pooka", {
	health = 700, experience = 600, speed = 115,
	outfit = { look = 978 },
	corpse = 25827,
	pushes_creatures = false,

	bestiary = {
		number = 1436, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist (nighttime) and its underground (all day).",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "*sniff sniff* Mhmmm ... mortal flesh.", "Hoppel-di-hopp!", "I'll gnaw away your toes!" },

	loot = {
		{ "gold coin", chance = 100, count = 192 },
		{ 3595, chance = 20.6, count = 2 }, -- carrot
		{ "strong health potion", chance = 12.1 },
		{ "fairy wings", chance = 10.5 },
		{ "orange mushroom", chance = 10 },
		{ "shimmering beetles", chance = 9.56 },
		{ "stone herb", chance = 6.98 },
		{ "orange mushroom", chance = 5.155 },
		{ "small stone", chance = 4.61, count = 5 },
		{ "cookie", chance = 3.82, count = 5 },
		{ "small enchanted ruby", chance = 3.4, count = 2 },
		{ "prismatic quartz", chance = 2.5 },
		{ 3049, chance = 0.492 }, -- stealth ring
		{ "crystal of focus", chance = 0.06 },
		{ "carrot on a stick", chance = 0.02 },
	},

	resists = { physical = 20, energy = -10, earth = 40, fire = 20, ice = 20, holy = -20, death = 30 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 } },
		{ element = "earth", damage = { 0, 50 }, chance = 15, range = 4, effect = "stones", missile = "small stone" },
		-- earth damage
		{ over_time = { condition = "poison", total = { 50, 100 }, every = 2 }, chance = 15, range = 3, effect = "poison area" },
		{ drunk = 5, chance = 11, length = 4, spread = 2, effect = "stun" },
	},

	armor = 41, defense = 38, mitigation = 1.65,
	defenses = {
		{ heals = { 40, 60 }, chance = 25, effect = "green magic" },
	},
})
