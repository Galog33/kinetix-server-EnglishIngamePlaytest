monster("Afflicted Strider", {
	health = 10000, experience = 6550, speed = 135,
	outfit = { look = 1403 },
	corpse = 36719,

	bestiary = {
		number = 2094, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Antrum of the Fallen.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	steady = 70,
	avoids = { "fire" },

	says = { "Knorror norror", "Grwahr wahr wahr" },

	loot = {
		{ "platinum coin", chance = 100, count = 16 },
		{ "afflicted strider worms", chance = 10.393 },
		{ "guardian halberd", chance = 8.94 },
		{ "crystal sword", chance = 8.493 },
		{ "violet gem", chance = 6.593 },
		{ "green crystal shard", chance = 6.479 },
		{ "violet crystal shard", chance = 5.14 },
		{ "doublet", chance = 4.807 },
		{ "afflicted strider head", chance = 4.579 },
		{ "knight armor", chance = 4.36 },
		{ "belted cape", chance = 3.572 },
		{ "machete", chance = 3.572 },
		{ "spirit cloak", chance = 2.907 },
		{ "magma coat", chance = 2.346 },
		{ "serpent sword", chance = 2.128 },
		{ "focus cape", chance = 2.128 },
		{ "ice rapier", chance = 2.128 },
		{ "titan axe", chance = 1.786 },
		{ "mercenary sword", chance = 1.454 },
		{ "haunted blade", chance = 1.34 },
		{ "knight axe", chance = 1.226 },
		{ "broadsword", chance = 1.007 },
	},

	resists = { physical = 5, earth = 10, fire = -10, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "earth", damage = { 550, 650 }, chance = 30, range = 3, missile = "poison" },
		{ element = "death", damage = { 650, 800 }, chance = 40, radius = 5, effect = "groundshaker" },
	},

	armor = 68, defense = 68, mitigation = 2.99,
	defenses = {
		{ hastens = { by = 0.45, lasts = 5 }, chance = 25, effect = "red magic" },
	},
})
