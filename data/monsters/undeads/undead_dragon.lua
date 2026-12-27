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
		{ "golden mug", chance = 5.402 },
		{ "black pearl", chance = 20.502, count = 2 },
		{ "small sapphire", chance = 25.533, count = 2 },
		{ "gold coin", chance = 31.95, count = 100 },
		{ "gold coin", chance = 49.95, count = 98 },
		{ "platinum coin", chance = 46.8, count = 5 },
		{ "life crystal", chance = 2.25 },
		{ "war axe", chance = 1.161 },
		{ "golden armor", chance = 0.774 },
		{ "knight armor", chance = 4.95 },
		{ "royal helmet", chance = 1.548 },
		{ "power bolt", chance = 13.671, count = 15 },
		{ "hardened bone", chance = 12.762 },
		{ 6299, chance = 1.035 }, -- death ring
		{ "demonic essence", chance = 11.214 },
		{ "assassin star", chance = 23.985, count = 5 },
		{ "dragon slayer", chance = 0.774 },
		{ "dragonbone staff", chance = 3.6 },
		{ "great mana potion", chance = 19.341 },
		{ "great health potion", chance = 19.08 },
		{ "divine plate", chance = 0.387 },
		{ "skullcracker armor", chance = 0.261 },
		{ "gold ingot", chance = 0.513 },
		{ "unholy bone", chance = 30.042 },
		{ "spellweaver's robe", chance = 0.774 },
	},

	resists = { physical = 5, earth = 100, fire = 100, drown = 100, ice = 90, holy = -25, death = 100 },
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

	armor = 40, defense = 40,
	defenses = {
		{ heals = { 200, 250 }, chance = 15, effect = "blue magic" },
	},
})
