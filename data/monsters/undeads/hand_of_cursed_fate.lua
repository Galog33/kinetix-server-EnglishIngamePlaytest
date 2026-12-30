monster("Hand of Cursed Fate", {
	health = 6600, experience = 5000, speed = 130,
	outfit = { look = 230 },
	corpse = 6311,

	bestiary = {
		number = 281, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Pits of Inferno, The Battlefield, The Arcanum, The Blood Halls and The Crystal Caves.",
	},

	flees_below = 2000, steady = 20,

	loot = {
		{ "platinum coin", chance = 91, count = 7 },
		{ "gold coin", chance = 54.6, count = 100 },
		{ "gold coin", chance = 54.6, count = 100 },
		{ "gold coin", chance = 45.5, count = 67 },
		{ "soul orb", chance = 28.311 },
		{ "flask of demonic blood", chance = 27.3, count = 4 },
		{ "great mana potion", chance = 18.191, count = 2 },
		{ "ultimate health potion", chance = 16.38 },
		{ "mind stone", chance = 15.4 },
		{ "assassin star", chance = 15.2, count = 5 },
		{ "small sapphire", chance = 14.3, count = 4 },
		{ "demonic essence", chance = 10.92 },
		{ "protection amulet", chance = 10.1 },
		{ "yellow gem", chance = 5.405 },
		{ "emerald bangle", chance = 5.15 },
		{ "wand of inferno", chance = 5.087 },
		{ "knight armor", chance = 4.14 },
		{ "sudden death rune", chance = 3.822, count = 8 },
		{ 3051, chance = 2.866 }, -- energy ring
		{ "blue gem", chance = 1.71 },
		{ 6299, chance = 1.592 }, -- death ring
		{ "crown armor", chance = 1.274 },
		{ "platinum amulet", chance = 0.915 },
		{ "violet gem", chance = 0.637 },
		{ "skull staff", chance = 0.637 },
		{ "gold ingot", chance = 0.637 },
		{ "mysterious voodoo skull", chance = 0.225 },
		{ "boots of haste", chance = 0.166 },
		{ "abyss hammer", chance = 0.0786 },
		{ "stone skin amulet", chance = 0.0052 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 5, earth = 100, fire = 100, ice = -10, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 520 }, over_time = { condition = "poison", total = 380, every = 4 } },
		{ element = "mana drain", damage = { 0, 620 }, chance = 15, range = 1 },
		{ drunk = 3, chance = 10, radius = 4, effect = "small clouds" },
		{ element = "life drain", damage = { 220, 880 }, chance = 15, range = 1, effect = "small clouds" },
	},

	armor = 53, defense = 25, mitigation = 2.99,
	defenses = {
		{ hastens = { by = 1, lasts = 5 }, chance = 15, effect = "red magic" },
		{ invisible = 10, chance = 10, effect = "blue magic" },
		{ heals = { 100, 250 }, chance = 20, effect = "blue magic" },
	},
})
