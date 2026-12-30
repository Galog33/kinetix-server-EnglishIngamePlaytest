monster("Haunted Dragon", {
	health = 6500, experience = 6500, speed = 140,
	outfit = { look = 231 },
	race = "undead",
	corpse = 6305,
	prey = false,

	bestiary = {
		number = 1376, class = "dragon", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "rare",
		places = "The First Dragons Lair, fourth floor.",
	},

	steady = 70,
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 55.5, count = 98 },
		{ "gold coin", chance = 35.5, count = 100 },
		{ "platinum coin", chance = 33.8, count = 2 },
		{ "unholy bone", chance = 33.38 },
		{ "ancient coin", chance = 30.1, count = 2 },
		{ "small sapphire", chance = 28.37, count = 2 },
		{ "assassin star", chance = 26.65, count = 5 },
		{ "black pearl", chance = 22.78, count = 2 },
		{ "great mana potion", chance = 21.49, count = 2 },
		{ "great health potion", chance = 21.2, count = 2 },
		{ "hardened bone", chance = 14.18 },
		{ "demonic essence", chance = 12.46 },
		{ "mind stone", chance = 8.14 },
		{ "dragon necklace", chance = 6.93 },
		{ 3039, chance = 5.02 }, -- red gem
		{ "dark shield", chance = 4.53 },
		{ "dark armor", chance = 4.28 },
		{ "dragonbone staff", chance = 4 },
		{ "gold ingot", chance = 3.48 },
		{ 6299, chance = 2.14 }, -- death ring
		{ "life crystal", chance = 1.31 },
		{ "dragon slayer", chance = 0.86 },
		{ "spellweaver's robe", chance = 0.86 },
		{ "skullcracker armor", chance = 0.29 },
	},

	resists = { earth = 100, fire = 20, ice = 50, holy = -40, death = 100 },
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

	armor = 58, defense = 40, mitigation = 2.54,
	defenses = {
		{ heals = { 200, 250 }, chance = 15, effect = "blue magic" },
	},
})
