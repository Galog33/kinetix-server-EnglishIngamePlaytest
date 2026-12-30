-- ASSUMED(15.40): the attacks, the defenses and the loot besides the midnight shard
monster("Doomsday Cultist", {
	health = 125, experience = 100, speed = 75,
	outfit = { look = 194, head = 95, body = 76, legs = 95, feet = 76 },
	corpse = 18174,
	prey = false,

	bestiary = {
		number = 583, class = "human", kills = { 2, 3, 5 }, points = 30, stars = 2, occurrence = "very rare",
		places = "Tarpit Tomb around the Lightbringers basin.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "An age of darkness is at hand!", "Fear the night without an end!", "The end of the world is near!" },

	loot = {
		{ "midnight shard", chance = 1.88 },
	},

	resists = { energy = 30, earth = 20, ice = 10, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ element = "death", damage = { 0, 60 }, chance = 20, range = 7, missile = "death" },
	},

	armor = 9, defense = 12, mitigation = 0.8,
})
