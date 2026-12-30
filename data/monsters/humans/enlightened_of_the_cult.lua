monster("Enlightened of the Cult", {
	health = 700, experience = 500, speed = 100,
	outfit = { look = 193 },
	corpse = 18110,

	bestiary = {
		number = 252, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Goroma, Formorgar Mines, Magician Quarter, Forbidden Temple.",
	},

	distance = 4, steady = 50,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Praise to my master Urgith!",
		"You will rise as my servant!",
		"Praise to my masters! Long live the triangle!",
		"You will die in the name of the triangle!",
	},

	loot = {
		{ "gold coin", chance = 64.55, count = 92 },
		{ "cultish mask", chance = 10.25 },
		{ 2828, chance = 0.91 }, -- book
		{ "cultish symbol", chance = 0.89 },
		{ "protection amulet", chance = 0.79 },
		{ "strong mana potion", chance = 0.74 },
		{ "small sapphire", chance = 0.55 },
		{ 6090, chance = 0.49 }, -- music sheet
		{ 3051, chance = 0.45 }, -- energy ring
		{ "pirate voodoo doll", chance = 0.43 },
		{ "skull staff", chance = 0.35 },
		{ "platinum amulet", chance = 0.2 },
		{ "wand of inferno", chance = 0.18 },
		{ "piggy bank", chance = 0.13 },
		{ "jewelled backpack", chance = 0.1 },
		{ "amber staff", chance = 0.1 },
		{ "broken key ring", chance = 0.1 },
		{ "mysterious voodoo skull", chance = 0.0774 },
		{ "blue robe", chance = 0.04 },
	},

	resists = { physical = -5, energy = -5, ice = 20, holy = 20, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, over_time = { condition = "poison", total = 4, every = 4 } },
		{ element = "life drain", damage = { 70, 185 }, chance = 25, range = 1, radius = 1, effect = "holy area", missile = "holy", aim = "target" },
		{ drunk = 5, chance = 10, range = 7, effect = "holy", missile = "holy" },
		{ slows = { by = 0.36, lasts = 6 }, chance = 10, range = 7, effect = "red magic" },
	},

	armor = 40, defense = 25, mitigation = 1.87,
	defenses = {
		{ heals = { 60, 90 }, chance = 25, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "yellow rings" },
	},

	summons = {
		most = 2,
		{ "Crypt Shambler", chance = 10, most = 1 },
		{ "Ghost", chance = 10, most = 1 },
	},
})
