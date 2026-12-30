-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Waspoid.
monster("Chopper", {
	description = "Chopper",
	health = 7200, experience = 5400, speed = 155,
	outfit = { look = 462 },
	race = "venom",
	corpse = 13983,
	prey = false,

	boss = { number = 852, rank = "bane" },

	avoids = { "fire", "energy" },

	says = {
		"Bzzzzzzzrrrrzzzzzzrrrrr!",
		"Peeex!",
	},

	loot = {
		{ "waspoid claw" },
		{ "gold coin", count = 187 },
		{ "platinum coin", chance = 95.5, count = 4 },
		{ "compound eye", chance = 78.7 },
		{ "waspoid wing", chance = 76.4 },
		{ "small topaz", chance = 56.2, count = 2 },
		{ "great health potion", chance = 46.1, count = 2 },
		{ "great mana potion", chance = 34.8, count = 2 },
		{ "black pearl", chance = 30.3 },
		{ "yellow gem", chance = 13.5 },
		{ "emerald bangle", chance = 6.74 },
	},

	resists = { physical = -2, energy = 25, earth = 100, fire = -10, holy = -7, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "earth", damage = { 100, 300 }, chance = 18, range = 7, radius = 3, effect = "poison area", missile = "poison", aim = "target" },
	},

	armor = 36, defense = 36, mitigation = 2.44,
	defenses = {
		{ heals = { 5, 20 }, chance = 30, effect = "blue magic" },
	},
})
