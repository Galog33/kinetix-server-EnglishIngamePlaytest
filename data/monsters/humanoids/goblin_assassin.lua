monster("Goblin Assassin", {
	health = 75, experience = 52, speed = 70,
	outfit = { look = 296 },
	corpse = 6002,
	mana = 360, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 463, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Femor Hills, Edron Goblin Cave and Fenrock.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Goblin Powahhh!", "Me kill you!", "Me green menace!", "Gobabunga!", "Gooobliiiins!" },

	loot = {
		{ "gold coin", chance = 50, count = 9 },
		{ "dagger", chance = 17 },
		{ 3115, chance = 13 }, -- bone
		{ 3578, chance = 12.4 }, -- fish
		{ "leather helmet", chance = 10.2 },
		{ "small stone", chance = 9.9, count = 3 },
		{ "small axe", chance = 9.8 },
		{ "short sword", chance = 8.82 },
		{ "leather armor", chance = 7.24 },
		{ "mouldy cheese", chance = 6.61 },
		{ "bone club", chance = 4.77 },
	},

	resists = { energy = 20, earth = -10, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ drunk = 10, chance = 10, missile = "poison" },
		{ element = "physical", damage = { 0, 35 }, chance = 10, range = 6, missile = "throwing knife" },
	},

	armor = 6, defense = 15, mitigation = 0.24,
	defenses = {
		{ invisible = 10, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.1, lasts = 3 }, chance = 15, effect = "red magic" },
	},
})
