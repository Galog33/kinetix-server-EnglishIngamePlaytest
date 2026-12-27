monster("Crystalcrusher", {
	health = 570, experience = 500, speed = 195,
	outfit = { look = 511 },
	race = "venom",
	corpse = 16197,

	bestiary = {
		number = 869, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Crystal Grounds, Mushroom Farms, Middle Spike.",
	},

	steady = 80,
	avoids = { "fire", "energy" },
	events = { "MiddleSpikeDeath" },

	says = { "Creak!", "Crackle!" },

	loot = {
		{ "gold coin", chance = 85, count = 90 },
		{ "crystalline arrow", chance = 5, count = 3 },
		{ "green crystal splinter", chance = 4.92 },
		{ "brown crystal splinter", chance = 5.25 },
		{ "blue crystal splinter", chance = 5 },
		{ "crystalline spikes", chance = 3.69 },
	},

	resists = { energy = -5, earth = 100, fire = 15, ice = -3, holy = -10, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 167 } },
		{ element = "earth", damage = { 110, 260 }, chance = 10, radius = 3, effect = "green rings", aim = "target" },
	},

	armor = 48, defense = 20, mitigation = 1.29,
	defenses = {
		{ heals = { 5, 15 }, chance = 30, effect = "blue magic" },
		{ heals = { 129, 175 }, chance = 10, effect = "blue magic" },
	},
})
