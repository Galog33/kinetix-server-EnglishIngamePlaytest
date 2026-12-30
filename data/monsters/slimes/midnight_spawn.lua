monster("Midnight Spawn", {
	health = 2000, experience = 900, speed = 170,
	outfit = { look = 315 },
	race = "undead",
	corpse = 11317,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 584, class = "slime", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Forbidden Lands around the Lightbringers basin.",
	},

	retarget = false,
	steady = 85,
	avoids = { "energy" },

	loot = {
		{ "midnight shard", chance = 8.333 },
	},

	resists = { physical = 10, energy = 10, earth = 80, fire = 30, ice = -10, holy = 30, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 40, defense = 10, mitigation = 1.87,
})
