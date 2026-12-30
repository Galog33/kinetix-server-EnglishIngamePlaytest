monster("Mean Lost Soul", {
	health = 5000, experience = 5580, speed = 250,
	outfit = { look = 1268, body = 14, feet = 83 },
	race = "undead",
	corpse = 32610,
	illusionable = true,

	bestiary = {
		number = 1865, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Brain Grounds, Netherworld, Zarganash.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	says = { "Chew, chew, chew!", "zz zzz zzz" },

	loot = {
		{ "platinum coin", chance = 72.1 },
		{ "lost soul", chance = 36.22 },
		{ "death toll", chance = 4.89 },
		{ "skull staff", chance = 4.54 },
		{ "machete", chance = 3.52 },
		{ "ensouled essence", chance = 2.76 },
		{ "fire axe", chance = 1.4 },
		{ "ivory comb", chance = 1.2 },
		{ "mercenary sword", chance = 1.05 },
		{ "haunted blade", chance = 0.96 },
		{ "warrior's axe", chance = 0.73 },
		{ "twiceslicer", chance = 0.31 },
		{ "stone skin amulet", chance = 0.064 },
	},

	resists = { physical = 55, energy = 30, earth = 20, holy = -30, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "earth", damage = { 300, 550 }, every = 1.7, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 300, 550 }, every = 1.7, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 300, 550 }, every = 1.7, chance = 35, radius = 3, effect = "death area" },
	},

	armor = 80, defense = 40, mitigation = 3.68,
})
