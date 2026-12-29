-- ASSUMED(15.40): the attacks, the defenses and the loot besides the midnight shard
monster("Nightslayer", {
	health = 400, experience = 250, speed = 130,
	outfit = { look = 152, head = 95, body = 95, legs = 95, feet = 95, addons = 3 },
	corpse = 18174,
	pushes_items = false, prey = false,

	bestiary = {
		number = 579, class = "human", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Hellgate around the Lightbringers basin.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	loot = {
		{ "gold coin", chance = 80, count = 60 },
		{ "midnight shard", chance = 2.06 },
	},

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "physical", damage = { 0, 100 }, chance = 20, range = 7, missile = "throwing star" },
	},

	armor = 20, defense = 20,
})
