monster("Undead Gladiator", {
	health = 1000, experience = 800, speed = 110,
	outfit = { look = 306 },
	race = "undead",
	corpse = 8909,

	bestiary = {
		number = 508, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Arena and Zoo Quarter, Krailos.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = {
		"Let's battle it out in a duel!",
		"Bring it!",
		"I'll fight here in eternity and beyond.",
		"I will not give up!",
		"Another foolish adventurer who tries to beat me.",
	},

	loot = {
		{ "gold coin", chance = 50.5, count = 48 },
		{ "gold coin", chance = 44, count = 100 },
		{ "throwing star", chance = 15.7, count = 18 },
		{ 3307, chance = 11.28 }, -- scimitar
		{ "brass legs", chance = 5.5 },
		{ "broken gladiator shield", chance = 5.2 },
		{ "belted cape", chance = 5 },
		{ "brass armor", chance = 4.7 },
		{ "hunting spear", chance = 4.2 },
		{ "plate legs", chance = 2.444 },
		{ "protection amulet", chance = 2.2 },
		{ "two handed sword", chance = 1.9 },
		{ "plate armor", chance = 1.7 },
		{ "dark helmet", chance = 1.46 },
		{ "health potion", chance = 0.35 },
		{ "knight axe", chance = 0.28 },
		{ "flask of warrior's sweat", chance = 0.21 },
		{ "stone skin amulet", chance = 0.103 },
		{ "crusader helmet", chance = 0.1 },
		{ 3049, chance = 0.03 }, -- stealth ring
	},

	resists = { energy = 20, earth = -10, fire = 80, holy = 10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "physical", damage = { 0, 135 }, chance = 20, range = 7, missile = "whirling sword" },
	},

	armor = 35, defense = 45, mitigation = 2.44,
	defenses = {
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
