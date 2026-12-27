monster("Shadow Hound", {
	health = 555, experience = 600, speed = 115,
	outfit = { look = 322 },
	corpse = 9009,
	prey = false,

	bestiary = {
		number = 582, class = "demon", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Ramoa around the Lightbringers basin.",
	},

	retarget = false,

	says = { "Grrrr!" },

	loot = {
		{ "midnight shard", chance = 8.333 },
	},

	resists = { earth = 100, fire = -10, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "fire", damage = { 60, 160 }, chance = 24, effect = "fire attack", missile = "fire" },
	},

	armor = 38, defense = 55, mitigation = 1.04,
	defenses = {
		{ heals = { 60, 230 }, every = 1, chance = 15, effect = "blue magic" },
	},
})
