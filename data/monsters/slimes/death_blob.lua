monster("Death Blob", {
	health = 320, experience = 300, speed = 80,
	outfit = { look = 315 },
	race = "undead",
	corpse = 11317,
	pushes_creatures = false,

	bestiary = {
		number = 514, class = "slime", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Alchemist Quarter, Drefia, Razzachai, Souleater Mountains, Northern Zao Plantations and Raging Mage tower.",
	},

	retarget = false,
	steady = 85,
	avoids = { "fire", "energy" },

	says = { "Shlorz" },

	loot = {
		{ "glob of tar", chance = 18.47 },
	},

	resists = { physical = 20, energy = -10, earth = 100, fire = -10, ["life drain"] = 100, ice = 10, holy = -10, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "physical", damage = { 35, 60 }, chance = 25, range = 3, radius = 4, effect = "poff" },
		{ "death blob curse", chance = 5, range = 5 },
	},

	armor = 15, defense = 15, mitigation = 0.46,
	defenses = {
		{ heals = { 20, 30 }, chance = 5, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Death Blob", chance = 10 },
	},
})
