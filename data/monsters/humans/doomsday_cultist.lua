-- ASSUMED(15.40): the attacks, the defenses and the loot besides the midnight shard
monster("Doomsday Cultist", {
	health = 125, experience = 100, speed = 110,
	outfit = { look = 194, head = 95, body = 76, legs = 95, feet = 76 },
	corpse = 18174,
	pushes_items = false, prey = false,

	bestiary = {
		number = 583, class = "human", kills = { 2, 3, 5 }, points = 30, stars = 2, occurrence = "very rare",
		places = "Tarpit Tomb around the Lightbringers basin.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	loot = {
		{ "gold coin", chance = 80, count = 30 },
		{ "midnight shard", chance = 1.88 },
	},

	resists = { death = 100 },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ element = "death", damage = { 0, 60 }, chance = 20, range = 7, missile = "death" },
	},

	armor = 12, defense = 12,
})
