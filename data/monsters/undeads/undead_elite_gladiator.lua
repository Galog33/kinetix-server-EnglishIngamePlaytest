monster("Undead Elite Gladiator", {
	health = 8000, experience = 5700, speed = 150,
	outfit = { look = 306 },
	race = "undead",
	corpse = 8909,

	bestiary = {
		number = 1675, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Deep Desert.",
	},

	prefers = { nearest = 100 },
	avoids = { "poison" },

	loot = {
		{ "platinum coin", chance = 100, count = 40 },
		{ "belted cape", chance = 26.8 },
		{ "throwing star", chance = 14.8, count = 18 },
		{ 3307, chance = 10.4 }, -- scimitar
		{ "ultimate health potion", chance = 8.67 },
		{ "knight axe", chance = 7.49 },
		{ "flask of warrior's sweat", chance = 5.54 },
		{ "great health potion", chance = 5.23 },
		{ "hunting spear", chance = 4.87 },
		{ "broken gladiator shield", chance = 4.87 },
		{ "plate legs", chance = 4.87 },
		{ "two handed sword", chance = 2 },
		{ "plate armor", chance = 1.69 },
		{ "dark helmet", chance = 1.64 },
		{ "protection amulet", chance = 1.54 },
		{ "stone skin amulet", chance = 0.359 },
		{ 3049, chance = 0.23 }, -- stealth ring
		{ "crusader helmet", chance = 0.15 },
		{ "relic sword", chance = 0.15 },
	},

	resists = { energy = 20, earth = -10, fire = 80, holy = 10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 550 } },
		{ element = "physical", damage = { 300, 550 }, every = 1.5, chance = 20, range = 7, missile = "whirling sword" },
		{ element = "life drain", damage = { 300, 500 }, every = 1, chance = 15, range = 5, radius = 3, effect = "hit area" },
	},

	armor = 85, defense = 45, mitigation = 3.82,
	defenses = {
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
