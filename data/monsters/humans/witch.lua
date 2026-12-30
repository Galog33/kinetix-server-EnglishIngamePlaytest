monster("Witch", {
	health = 300, experience = 120, speed = 102,
	outfit = { look = 54 },
	corpse = 18254,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 54, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Vandura, west of the Dwarf Mines in a small house, Amazon Tower north of Carlin, Triangle Tower, Temple of Xayepocax, Green Claw Swamp and Amazon Camp (Venore), Dark Cathedral (2 levels underground), Goroma Volcano (underground), west from Necromant House, Mammoth Shearing Factory, Trade Quarter in Yalahar, The Witches' Cliff (only accessible during a quest).",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 30,
	avoids = { "fire", "poison" },

	says = { "Herba budinia ex!", "Horax Pokti!", "Hihihihi!" },

	loot = {
		{ "gold coin", chance = 64, count = 40 },
		{ "cookie", chance = 29.75, count = 8 },
		{ 3012, chance = 10.12 }, -- wolf tooth chain
		{ "witch broom", chance = 10 },
		{ "star herb", chance = 8.95 },
		{ "leather boots", chance = 4.95 },
		{ "cape", chance = 4.87 },
		{ "sickle", chance = 3.91 },
		{ "garlic necklace", chance = 2.57 },
		{ "coat", chance = 2.01 },
		{ "necrotic rod", chance = 1.14 },
		{ "bag of apple slices", chance = 0.92 },
		{ "silver dagger", chance = 0.5 },
		{ "witch hat", chance = 0.08 },
		{ "stuffed toad", chance = 0.01 },
	},

	resists = { physical = -5, energy = 100, earth = 20, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "fire", damage = { 30, 75 }, chance = 20, range = 7, effect = "burning", missile = "fire" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 1, missile = "fire", aim = "target" },
		{ becomes = { monster = "green frog", lasts = 2 }, chance = 1, range = 5, aim = "target" },
	},

	armor = 8, defense = 15, mitigation = 0.48,
})
