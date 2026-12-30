-- ASSUMED(15.40): how often each attack comes, its experience, speed, armor, like the Spitter.
monster("Rotspit", {
	description = "Rotspit",
	health = 6800, experience = 4500, speed = 135,
	outfit = { look = 461 },
	race = "venom",
	corpse = 13979,
	prey = false,

	boss = { number = 854, rank = "bane" },

	avoids = { "fire", "energy" },

	says = {
		"Spotz!",
		"Schlopfth!",
	},

	loot = {
		{ "spitter nose" },
		{ "gold coin", count = 139 },
		{ "platinum coin", chance = 85.2, count = 4 },
		{ "compound eye", chance = 77 },
		{ "great mana potion", chance = 50.8, count = 2 },
		{ "small emerald", chance = 49.2, count = 2 },
		{ "small amethyst", chance = 44.3, count = 2 },
		{ "great health potion", chance = 44.3, count = 2 },
		{ "brown mushroom", chance = 42.6, count = 2 },
		{ "crystal sword", chance = 16.4 },
		{ 3053, chance = 3.28 }, -- time ring
		{ 281, chance = 3.28 }, -- giant shimmering pearl
		{ "crusader helmet", chance = 1.64 },
	},

	resists = { energy = -11, earth = 100, fire = 5, ice = -5, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "earth", damage = { 200, 500 }, chance = 16, range = 7, radius = 3, effect = "poison area", missile = "poison", aim = "target" },
	},

	armor = 48, defense = 48, mitigation = 2.54,
	defenses = {
		{ heals = { 5, 20 }, chance = 30, effect = "blue magic" },
		{ hastens = { by = 0.3, lasts = 5 }, chance = 12, effect = "red magic" },
	},
})
