monster("Freakish Lost Soul", {
	health = 7000, experience = 7020, speed = 260,
	outfit = { look = 1268, body = 74, feet = 83 },
	race = "undead",
	corpse = 32610,
	illusionable = true,

	bestiary = {
		number = 1866, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Brain Grounds, Netherworld, Zarganash.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", chance = 100, count = 5 },
		{ "lost soul", chance = 45.24 },
		{ "death toll", chance = 6.25 },
		{ "gemmed figurine", chance = 6.18 },
		{ "emerald bangle", chance = 5.98 },
		{ "ensouled essence", chance = 2.72 },
		{ 23529, chance = 1.22 }, -- ring of blue plasma
		{ "silver hand mirror", chance = 1.09 },
		{ "ornate crossbow", chance = 1.09 },
		{ "crystal crossbow", chance = 0.27 },
		{ "stone skin amulet", chance = 0.261 },
	},

	resists = { physical = 60, energy = 35, earth = 70, holy = -40, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "earth", damage = { 300, 550 }, every = 1.7, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 150, 550 }, every = 1.7, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 150, 550 }, every = 1.7, chance = 35, radius = 4, effect = "death area" },
		{ element = "energy", damage = { 150, 550 }, every = 1.7, chance = 20, radius = 4, effect = "energy area" },
	},

	armor = 85, defense = 40, mitigation = 4.15,
})
