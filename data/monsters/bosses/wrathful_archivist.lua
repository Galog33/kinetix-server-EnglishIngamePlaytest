-- ASSUMED(15.40): how it attacks, its speed, armor, like the Acolyte of the Cult.
monster("Wrathful Archivist", {
	description = "Wrathful Archivist",
	health = 15000, experience = 24000, speed = 150,
	outfit = { look = 194, head = 90, body = 116, legs = 90, feet = 57, addons = 3 },
	corpse = 18038,
	prey = false,

	boss = { number = 2681, rank = "archfoe" },

	distance = 4,

	says = {
		"THIS KNOWLEDGE IS FORBIDDEN!",
		"YOU HAVE FAILED, MORTAL.",
		"CRUEL MORTAL!",
		"WHAT! KEEP YOUR HANDS OFF THIS, MORTAL!",
		"How many times do I have to repeat, THIS IS A LIBRARY!",
		"READ AND COMPREHEND MORTAL",
		"THEY ARE BOUND TO ME, HOW DARE YOU",
		"Everything you do will only make me stronger.",
	},

	loot = {
		{ "platinum coin", chance = 86, count = { 10, 69 } }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80, count = 2 }, -- ASSUMED(15.40): the chance
		{ "ultimate mana potion", chance = 32 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13, count = 5 }, -- ASSUMED(15.40): the chance
		{ "small amethyst", chance = 8.8, count = 3 }, -- ASSUMED(15.40): the chance
		{ "small emerald", chance = 8.3, count = 3 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 8, count = 3 }, -- ASSUMED(15.40): the chance
		{ "blue crystal splinter", chance = 7.7, count = 2 }, -- ASSUMED(15.40): the chance
		{ "strong mana potion", chance = 7.7, count = 10 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.4, count = 3 }, -- ASSUMED(15.40): the chance
		{ "proficiency catalyst", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "blue crystal shard", chance = 6.3 }, -- ASSUMED(15.40): the chance
		{ "violet crystal shard", chance = 5.9, count = 2 }, -- ASSUMED(15.40): the chance
		{ "mana potion", chance = 5.3, count = 14 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "violet gem", chance = 4.2 }, -- ASSUMED(15.40): the chance
		{ "terra amulet", chance = 3.2, count = 2 }, -- ASSUMED(15.40): the chance
		{ 3052, chance = 2.8, count = 2 }, -- life ring. ASSUMED(15.40): the chance
		{ "wand of inferno", chance = 2.5, count = 2 }, -- ASSUMED(15.40): the chance
		{ "magma amulet", chance = 2 }, -- ASSUMED(15.40): the chance
		{ 6299, chance = 1.8, count = 2 }, -- death ring. ASSUMED(15.40): the chance
		{ "lightning pendant", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ 3053, chance = 1.5, count = 2 }, -- time ring. ASSUMED(15.40): the chance
		{ "wand of cosmic energy", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "spellweaver's robe", chance = 0.85 }, -- ASSUMED(15.40): the chance
		{ "spellbook of mind control", chance = 0.73 }, -- ASSUMED(15.40): the chance
		{ "blank imbuement scroll", chance = 0.52 }, -- ASSUMED(15.40): the chance
		{ 51657, chance = 0.3 }, -- sand-filled horn. ASSUMED(15.40): the chance
	},

	resists = { physical = -10, energy = -10, earth = 20, ice = 20, holy = 20, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "death", damage = { 400, 700 }, chance = 18, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "energy", damage = { 350, 650 }, chance = 14, range = 7, radius = 3, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "fire", damage = { 350, 650 }, chance = 14, length = 5, spread = 3, effect = "fire area" },
	},

	armor = 65, defense = 65, mitigation = 1.78,
	defenses = {
		{ heals = { 200, 400 }, chance = 15, effect = "blue magic" },
	},
})
