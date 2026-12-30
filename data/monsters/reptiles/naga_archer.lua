monster("Naga Archer", {
	health = 4640, experience = 4640, speed = 182,
	outfit = { look = 1537, head = 55, body = 6, feet = 78, addons = 3 },
	corpse = 39225,

	bestiary = {
		number = 2260, class = "reptile", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Temple of the Moon Goddess.",
	},

	prefers = { nearest = 100 },
	distance = 3,

	says = { "Intruder! Don't violate this sanctuary!" },

	loot = {
		{ "platinum coin", count = 17 },
		{ "naga archer scales", chance = 15.05, count = 3 },
		{ "naga earring", chance = 12.85 },
		{ "naga armring", chance = 5.96 },
		{ 3007, chance = 5.33 }, -- crystal ring
		{ "hunting spear", chance = 3.76 },
		{ "crossbow", chance = 3.13 },
		{ "blue crystal shard", chance = 1.88 },
		{ "bow", chance = 1.57 },
		{ "emerald bangle", chance = 0.93 },
		{ "elvish bow", chance = 0.75 },
		{ "ornate crossbow", chance = 0.63 },
		{ 7441, chance = 0.63 }, -- ice cube
		{ "crystal crossbow", chance = 0.42 },
		{ "silver brooch", chance = 0.31 },
		{ "gemmed figurine", chance = 0.242 },
		{ "bullseye potion", chance = 0.178 },
	},

	resists = { physical = -10, energy = -10, earth = -15, fire = 20, ice = 20, holy = -20, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 95, 390 }, chance = 50, range = 6, effect = "purple energy", missile = "explosion" }, -- basic_attack
		{ "nagadeathattack", damage = { 430, 505 }, every = 2.5, chance = 20, range = 6 }, -- death_strike
		{ "nagadeath", damage = { 380, 470 }, every = 3, chance = 20 }, -- short_death_wave
		{ "death chain", damage = { 460, 520 }, every = 3.5, chance = 20, range = 6 }, -- death_chain
		{ element = "physical", damage = { 85, 190 }, every = 4, chance = 20, range = 6, effect = "purple energy", missile = "explosion" }, -- explosion_strike
	},

	armor = 63, defense = 110, mitigation = 2.76,
})
