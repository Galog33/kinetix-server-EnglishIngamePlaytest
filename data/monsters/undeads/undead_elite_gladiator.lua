monster("Undead Elite Gladiator", {
	health = 8000, experience = 5090, speed = 150,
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
		{ "platinum coin", chance = 44, count = 40 },
		{ "belted cape", chance = 0.5 },
		{ "ultimate health potion", chance = 0.5, count = 2 },
		{ "throwing star", chance = 0.5, count = 18 },
		{ "knight axe", chance = 0.25 },
		{ 3307, chance = 0.5 }, -- scimitar
		{ "protection amulet", chance = 0.25 },
		{ "hunting spear", chance = 0.25 },
		{ "broken gladiator shield", chance = 0.25 },
		{ "dark helmet", chance = 0.25 },
		{ "flask of warrior's sweat", chance = 0.25 },
		{ "plate armor", chance = 0.25 },
		{ "plate legs", chance = 0.25 },
		{ "two handed sword", chance = 0.25 },
		{ "great health potion", chance = 0.25, count = 2 },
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

	armor = 85, defense = 45, mitigation = 2.4,
	defenses = {
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
