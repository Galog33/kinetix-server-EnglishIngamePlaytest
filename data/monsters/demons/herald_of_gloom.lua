monster("Herald of Gloom", {
	health = 340, experience = 450, speed = 85,
	outfit = { look = 320 },
	race = "undead",
	corpse = 9001,
	prey = false,

	bestiary = {
		number = 586, class = "demon", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Edron Hero Cave around the Lightbringers basin.",
	},

	retarget = false,
	avoids = { "fire", "energy", "poison" },

	says = {
		"The powers of light are waning.",
		"You will join us in eternal night!",
		"The shadows will engulf the world.",
	},

	loot = {
		{ "midnight shard", chance = 1.886 },
	},

	resists = { physical = -10, earth = 70, fire = 40, holy = -10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 } },
		{ slows = { by = 0.6, lasts = 30 }, every = 3, chance = 10, range = 7, effect = "red magic" },
		{ element = "holy", damage = { 90, 170 }, chance = 24, range = 4, missile = "small holy" },
	},

	armor = 25, defense = 55, mitigation = 1.32,
	defenses = {
		{ hastens = { by = 0.2, lasts = 20 }, every = 1, chance = 15, effect = "red magic" },
		{ invisible = 10, every = 5, chance = 20, effect = "red magic" },
		{ becomes = { monster = "nightstalker", lasts = 6 }, every = 1.5, chance = 20, effect = "blue magic" },
		{ becomes = { monster = "werewolf", lasts = 6 }, every = 1.5, chance = 10, effect = "blue magic" },
		{ becomes = { monster = "the count", lasts = 6 }, every = 1.5, chance = 10, effect = "blue magic" },
		{ becomes = { monster = "grim reaper", lasts = 6 }, every = 1.5, chance = 10, effect = "blue magic" },
		{ becomes = { monster = "tarantula", lasts = 6 }, every = 1.5, chance = 10, effect = "blue magic" },
		{ becomes = { monster = "ferumbras", lasts = 6 }, every = 1.5, chance = 10, effect = "blue magic" },
	},
})
