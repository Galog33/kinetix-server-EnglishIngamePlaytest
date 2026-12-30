monster("Undead Dragon", {
	health = 8350, experience = 7500, speed = 165,
	outfit = { look = 231 },
	race = "undead",
	corpse = 6305,

	bestiary = {
		number = 282, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Helheim (single, isolated spawn), Pits of Inferno (Ashfalor's throneroom), Demon Forge (The Shadow Nexus and The Arcanum), under Razachai (including the Inner Sanctum), Chyllfroest, Oramond Fury Dungeon.",
	},

	steady = 70,
	avoids = { "energy" },

	shouts = { "FEEEED MY ETERNAL HUNGER!", "I SENSE LIFE" },

	loot = {
		{ "gold coin", chance = 49.95, count = 98 },
		{ "platinum coin", chance = 46.8, count = 5 },
		{ "gold coin", chance = 31.95, count = 100 },
		{ "unholy bone", chance = 30.042 },
		{ "great mana potion", chance = 25.3, count = 3 },
		{ "great health potion", chance = 25, count = 3 },
		{ "assassin star", chance = 23.985, count = 5 },
		{ "demonic essence", chance = 15.1 },
		{ "power bolt", chance = 13.671, count = 15 },
		{ "hardened bone", chance = 12.762 },
		{ "black pearl", chance = 9.84, count = 2 },
		{ "small sapphire", chance = 8.14, count = 2 },
		{ "golden mug", chance = 5.402 },
		{ "knight armor", chance = 4.95 },
		{ "dragonbone staff", chance = 3.6 },
		{ 6299, chance = 1.91 }, -- death ring
		{ "war axe", chance = 1.59 },
		{ "life crystal", chance = 1.5 },
		{ "gold ingot", chance = 1.28 },
		{ "dragon slayer", chance = 1 },
		{ "blue gem", chance = 0.919 },
		{ "royal helmet", chance = 0.903 },
		{ "golden armor", chance = 0.774 },
		{ "spellweaver's robe", chance = 0.774 },
		{ "divine plate", chance = 0.523 },
		{ "stone skin amulet", chance = 0.429 },
		{ "skullcracker armor", chance = 0.261 },
	},

	resists = { physical = 5, earth = 100, fire = 100, drown = 100, ice = 10, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 480 } },
		{ element = "physical", damage = { 300, 400 }, chance = 5, range = 7, radius = 4, effect = "hit area", aim = "target" },
		{ element = "death", damage = { 125, 600 }, chance = 10, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "earth", damage = { 100, 390 }, chance = 5, range = 7, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "earth", damage = { 0, 180 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ element = "earth", damage = { 150, 690 }, chance = 10, length = 8, spread = 3, effect = "poison area" },
		{ element = "life drain", damage = { 300, 700 }, chance = 10, length = 8, spread = 3, effect = "red magic" },
		{ element = "life drain", damage = { 100, 200 }, chance = 10, radius = 3, effect = "red magic" },
		{ "undead dragon curse", chance = 10 },
	},

	armor = 65, defense = 40, mitigation = 2.76,
	defenses = {
		{ heals = { 200, 250 }, chance = 15, effect = "blue magic" },
	},
})
