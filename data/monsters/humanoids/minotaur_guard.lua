monster("Minotaur Guard", {
	health = 185, experience = 160, speed = 95,
	outfit = { look = 29 },
	corpse = 5983,
	mana = 550, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 29, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ancient Temple, Mintwallin, Minotaur Pyramid, Maze of Lost Souls, Folda, Cyclopolis, Deeper Fibula Dungeon (level 50+ to open the door), Hero Cave, underground of Elvenbane, Plains of Havoc, Kazordoon Minotaur Cave, Foreigner Quarter.",
	},

	prefers = { nearest = 70, weakest = 10, most_harmful = 20 },
	avoids = { "fire", "energy", "poison" },

	says = { "Kirrl Karrrl!", "Kaplar" },

	loot = {
		{ "gold coin", chance = 59.64, count = 20 },
		{ "double axe", chance = 0.4 },
		{ "chain armor", chance = 2.98 },
		{ "brass armor", chance = 4.39 },
		{ "battle shield", chance = 2.15 },
		{ "fishing rod", chance = 0.48 },
		{ "minotaur leather", chance = 1 },
		{ 7401, chance = 0.08 }, -- minotaur trophy
		{ "health potion", chance = 0.4 },
		{ "minotaur horn", chance = 8.33, count = 2 },
		{ "piece of warrior armor", chance = 5.04 },
	},

	resists = { fire = 20, ice = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 15, defense = 20, mitigation = 1.31,
})
