monster("Orc Warrior", {
	health = 125, experience = 50, speed = 95,
	outfit = { look = 7 },
	corpse = 5979,
	mana = 360, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 7, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ancient Temple in Thais, Orc Fort, below Point of No Return in Outlaw Camp and inside a mountain north of it, Orc Peninsula, Folda, Edron Orc cave, Maze of Lost Souls, Elvenbane Castle, Foreigner Quarter, Zao Orc Land.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Alk!", "Trak grrrr brik.", "Grow truk grrrr." },

	loot = {
		{ "gold coin", chance = 65, count = 15 },
		{ "meat", chance = 15 },
		{ "broken helmet", chance = 10.8 },
		{ "chain armor", chance = 7.36 },
		{ "orc leather", chance = 4 },
		{ 23986, chance = 1.78 }, -- heavy old tome
		{ "skull belt", chance = 0.98 },
		{ "orc tooth", chance = 0.7 },
		{ "copper shield", chance = 0.56 },
		{ "light bandana", chance = 0.48 },
		{ "poison dagger", chance = 0.12 },
	},

	resists = { energy = 30, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 60 } },
	},

	armor = 8, defense = 15, mitigation = 0.56,
})
