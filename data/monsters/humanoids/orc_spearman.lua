monster("Orc Spearman", {
	health = 105, experience = 38, speed = 88,
	outfit = { look = 50 },
	corpse = 5996,
	mana = 310, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 50, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Orc Fortress, Folda Dungeon, Edron Orc Cave and around it, Ancient Temple, Venore Orc Cave, below the Point of No Return in Outlaw Camp, Plains of Havoc, North of Thais in the Orc Peninsula, Elvenbane and Orc Camp in Foreigner Quarter. Also found in Rookgaard West plains, Zao Orc Land.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Ugaar!" },

	loot = {
		{ "meat", chance = 30.2 },
		{ "gold coin", chance = 25.05, count = 11 },
		{ "spear", chance = 17.44 },
		{ "studded legs", chance = 10 },
		{ "studded helmet", chance = 9 },
		{ "machete", chance = 3 },
		{ "orc leather", chance = 2.3 },
		{ 23986, chance = 2.07 }, -- heavy old tome
		{ "orc tooth", chance = 0.15 },
	},

	resists = { energy = 20, earth = -10, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "physical", damage = { 0, 30 }, chance = 20, range = 7, missile = "spear" },
	},

	armor = 6, defense = 10, mitigation = 0.48,
})
