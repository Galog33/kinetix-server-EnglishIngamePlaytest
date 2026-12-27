monster("Waspoid", {
	description = "a Waspoid",
	health = 1100, experience = 830, speed = 155,
	outfit = { look = 462 },
	race = "venom",
	corpse = 13983,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 792, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "The Hive, Hive Outpost.",
	},

	prefers = { nearest = 100 },
	steady = 95,
	avoids = { "fire", "energy" },

	says = { "Peeex!", "Bzzzzzzzrrrrzzzzzzrrrrr!" },

	loot = {
		{ "emerald bangle", chance = 2.04 },
		{ "black pearl", chance = 4.23 },
		{ "gold coin", chance = 40, count = 100 },
		{ "gold coin", chance = 50, count = 35 },
		{ "platinum coin", chance = 40.43 },
		{ "yellow gem", chance = 1.04 },
		{ "waspoid claw", chance = 9.096 },
		{ "waspoid wing", chance = 13.89 },
		{ "compound eye", chance = 6.06 },
		{ "grasshopper legs", chance = 0.23 },
		{ "carapace shield", chance = 0.12 },
		{ "hive scythe", chance = 0.33 },
	},

	resists = { physical = -2, energy = 25, earth = 100, fire = -10, holy = -7, death = 5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 248 }, over_time = { condition = "poison", total = 400, every = 4 } },
		{ element = "earth", damage = { 110, 180 }, chance = 15, radius = 3, effect = "poison area", aim = "target" },
		{ element = "earth", damage = { 80, 100 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 36, defense = 25, mitigation = 1.54,
})
