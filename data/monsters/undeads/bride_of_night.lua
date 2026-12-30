-- ASSUMED(15.40): the attacks, the defenses and the loot besides the midnight shard
monster("Bride of Night", {
	health = 275, experience = 450, speed = 125,
	outfit = { look = 58 },
	race = "undead",
	corpse = 8744,
	prey = false,

	bestiary = {
		number = 587, class = "human", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Dwacatra around the Lightbringers basin.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "The darkness is coming!", "The light will be extinguished!", "Embrace the night!" },

	loot = {
		{ "midnight shard", chance = 3.98 },
	},

	resists = { energy = 15, earth = -10, ["life drain"] = 100, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "life drain", damage = { 0, 100 }, chance = 20, range = 1, effect = "red magic" },
	},

	armor = 15, defense = 20, mitigation = 1.01,
})
