monster("Goblin", {
	health = 50, experience = 25, speed = 60,
	outfit = { look = 61 },
	corpse = 6002,
	mana = 290, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 61, class = "humanoid", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Femor Hills, north east of Carlin, Edron Goblin Cave, Rookgaard (Premium Area), Maze of Lost Souls and Fenrock.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Zig Zag! Gobo attack!", "Me green, me mean!", "Bugga! Bugga!", "Help! Goblinkiller!", "Me have him!" },

	loot = {
		{ "small stone", chance = 15.29, count = 3 },
		{ "gold coin", chance = 50.32, count = 9 },
		{ 3115, chance = 1.13 }, -- bone
		{ "mouldy cheese", chance = 1 },
		{ "dagger", chance = 1.8 },
		{ "short sword", chance = 8.87 },
		{ "bone club", chance = 4.9 },
		{ "leather helmet", chance = 1.94 },
		{ "leather armor", chance = 2.51 },
		{ "small axe", chance = 9.7 },
		{ 3578, chance = 12.75 }, -- fish
		{ "goblin ear", chance = 0.91 },
	},

	resists = { energy = 20, earth = -10, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 10 } },
		{ element = "physical", damage = { 0, 25 }, chance = 10, range = 7, missile = "small stone" },
	},

	armor = 6, defense = 10, mitigation = 0.2,
})
