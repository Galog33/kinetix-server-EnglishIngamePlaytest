-- ASSUMED(15.40): the attacks, the defenses and the loot besides the midnight shard
monster("Bride of Night", {
	health = 275, experience = 450, speed = 130,
	outfit = { look = 58 },
	race = "undead",
	corpse = 8744,
	pushes_items = false, prey = false,

	bestiary = {
		number = 587, class = "undead", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Dwacatra around the Lightbringers basin.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	loot = {
		{ "gold coin", chance = 80, count = 60 },
		{ "midnight shard", chance = 3.98 },
	},

	resists = { ["life drain"] = 100, holy = -10, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "life drain", damage = { 0, 100 }, chance = 20, range = 1, effect = "red magic" },
	},

	armor = 20, defense = 20,
})
