monster("Orc", {
	health = 70, experience = 25, speed = 75,
	outfit = { look = 5 },
	corpse = 5966,
	mana = 300, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 5, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ulderek's Rock, Edron Orc Cave, Ancient Temple, Ice Islands, Venore Orc Cave, Rookgaard Orc Fortress, Rookgaard main cave, Fibula Dungeon, Elvenbane, Foreigner Quarter, Zao Orc Land.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Grow truk grrrrr.", "Prek tars, dekklep zurk.", "Grak brrretz!" },

	loot = {
		{ "gold coin", chance = 84.81, count = 14 },
		{ "meat", chance = 10.16 },
		{ "studded armor", chance = 7.86 },
		{ "studded shield", chance = 7.3 },
		{ "sabre", chance = 5.85 },
		{ "axe", chance = 4.96 },
		{ "studded helmet", chance = 2.95 },
		{ 23986, chance = 1.89 }, -- heavy old tome
		{ "orc leather", chance = 0.59 },
		{ "orc tooth", chance = 0.0798 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 35 } },
	},

	armor = 4, defense = 10, mitigation = 0.32,
})
