monster("Minotaur", {
	health = 100, experience = 50, speed = 84,
	outfit = { look = 25 },
	corpse = 5969,
	mana = 330, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 25, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Mino Hell (Rookgaard), Two outside Bear Room Quest, (Rookgaard) and also 2x on the premium side, Mintwallin, Folda, Minotaur Pyramid, Outlaw Camp, Kazordoon minotaur cave, Plains of Havoc, Elven Bane, Deeper Fibula Dungeon (level 50+ to open the door), Ancient Temple, Maze of Lost Souls, Thais Minotaur Camp, Foreigner Quarter.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Kaplar!", "Hurr" },

	loot = {
		{ "gold coin", chance = 67.5, count = 25 },
		{ "bronze amulet", chance = 0.11 },
		{ 3264, chance = 5 }, -- sword
		{ "axe", chance = 4 },
		{ "mace", chance = 12.84 },
		{ "brass helmet", chance = 7.7 },
		{ "chain armor", chance = 10 },
		{ "plate shield", chance = 20.02 },
		{ 3457, chance = 0.31 }, -- shovel
		{ "meat", chance = 5 },
		{ "minotaur leather", chance = 0.99 },
		{ "minotaur horn", chance = 2.09, count = 2 },
	},

	resists = { fire = 20, ice = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 45 } },
	},

	armor = 11, defense = 15, mitigation = 0.44,
})
