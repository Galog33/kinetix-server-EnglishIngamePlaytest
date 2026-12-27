monster("Naga Warrior", {
	health = 5530, experience = 5890, speed = 180,
	outfit = { look = 1539, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39225,

	bestiary = {
		number = 2261, class = "reptile", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Temple of the Moon Goddess.",
	},

	prefers = { nearest = 100 },

	says = { "Fear the wrath of the wronged!" },

	loot = {
		{ "platinum coin", count = 20 },
		{ "dagger", chance = 38.81 },
		{ "strong health potion", chance = 14.93, count = 2 },
		{ "naga warrior scales", chance = 10.6, count = 3 },
		{ "naga earring", chance = 6.42, count = 3 },
		{ 3307, chance = 5.52 }, -- scimitar
		{ "naga armring", chance = 3.73 },
		{ "plate armor", chance = 2.99 },
		{ "spiky club", chance = 2.09 },
		{ "serpent sword", chance = 1.94 },
		{ "violet crystal shard", chance = 2.64 },
		{ "katana", chance = 1.49 },
		{ "relic sword", chance = 0.6 },
		{ "knight armor", chance = 1.1 },
		{ 7441, chance = 0.3 }, -- ice cube
	},

	resists = { physical = 20, energy = -5, earth = -5, fire = 10, ice = 10, holy = -20, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 120, 340 } }, -- basic_attack
		{ element = "physical", damage = { 320, 430 }, every = 2.5, chance = 30, range = 3, effect = "yellow smoke" }, -- eruption_strike
		{ "nagadeathattack", damage = { 360, 415 }, every = 3, chance = 35 }, -- death_strike
		{ element = "life drain", damage = { 360, 386 }, every = 3.5, chance = 35, radius = 4, effect = "blood" }, -- great_blood_ball
	},

	armor = 78, defense = 110, mitigation = 2.19,
})
