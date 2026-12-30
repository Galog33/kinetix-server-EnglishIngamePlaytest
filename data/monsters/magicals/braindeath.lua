monster("Braindeath", {
	health = 1225, experience = 985, speed = 109,
	outfit = { look = 256 },
	race = "undead",
	corpse = 7256,
	light = { level = 3, color = 180 },

	bestiary = {
		number = 321, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Helheim, Demon Forge (The Arcanum), beneath Fenrock, Vandura Bonelord Cave, Alchemist Quarter and Cemetery Quarter.",
	},

	distance = 4, steady = 80,

	says = {
		"You have disturbed my thoughts!",
		"I will turn you into something more useful!",
		"Let me taste your brain!",
		"You will be punished!",
	},

	loot = {
		{ "gold coin", chance = 99.47, count = 89 },
		{ "bone sword", chance = 15.13 },
		{ "sniper arrow", chance = 9.56, count = 4 },
		{ "steel shield", chance = 5.94 },
		{ "piece of dead brain", chance = 5.03 },
		{ "bonelord eye", chance = 2.96 },
		{ "clerical mace", chance = 1.97 },
		{ "haunted blade", chance = 1.44 },
		{ 3059, chance = 0.93 }, -- spellbook
		{ "stone skin amulet", chance = 0.665 },
		{ "spiked squelcher", chance = 0.18 },
		{ "bonelord shield", chance = 0.1 },
		{ "bonelord helmet", chance = 0.1 },
	},

	resists = { physical = 15, energy = 10, earth = 100, fire = -15, ice = 20, holy = -20, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "energy", damage = { 93, 170 }, chance = 10, range = 7, missile = "energy" },
		{ element = "fire", damage = { 75, 125 }, chance = 10, range = 7, missile = "fire" },
		{ element = "death", damage = { 85, 170 }, chance = 10, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "earth", damage = { 65, 125 }, chance = 10, range = 7, missile = "poison" },
		{ element = "life drain", damage = { 75, 85 }, chance = 10, range = 7, effect = "red magic" },
		{ element = "mana drain", damage = { 0, 155 }, chance = 10, range = 7 },
	},

	armor = 13, defense = 12, mitigation = 1.05,
	defenses = {
		{ heals = { 150, 200 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.26, lasts = 5 }, chance = 15, effect = "red magic" },
	},

	summons = {
		most = 2,
		{ "Vampire", chance = 10 },
	},
})
