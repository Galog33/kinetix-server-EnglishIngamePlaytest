monster("Valkyrie", {
	health = 190, experience = 85, speed = 88,
	outfit = { look = 139, head = 113, body = 38, legs = 76, feet = 96 },
	corpse = 18242,
	mana = 450, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 12, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Amazon Camp (Venore), Amazon Camp (Carlin), Amazonia, single respawn to the north west of Thais, Foreigner Quarter in Yalahar.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Another head for me!", "Head off!", "Your head will be mine!", "Stand still!", "One more head for me!" },

	loot = {
		{ "spear", chance = 55, count = 3 },
		{ "gold coin", chance = 32, count = 12 },
		{ "meat", chance = 30 },
		{ "chain armor", chance = 10 },
		{ "red apple", chance = 7.5, count = 2 },
		{ "girlish hair decoration", chance = 5.9 },
		{ "hunting spear", chance = 5.155 },
		{ "protective charm", chance = 3.2 },
		{ "protection amulet", chance = 1.1 },
		{ "plate armor", chance = 0.83 },
		{ 3114, chance = 0.76 }, -- skull
		{ "health potion", chance = 0.5 },
		{ "double axe", chance = 0.43 },
		{ "small diamond", chance = 0.13 },
	},

	resists = { physical = -10, fire = 10, ice = 10, holy = 5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 70 } },
		{ element = "physical", damage = { 0, 50 }, chance = 15, range = 5, missile = "spear" },
	},

	armor = 12, defense = 12, mitigation = 0.36,
})
