monster("Eye of the Seven", {
	health = 120, experience = 0, speed = 0,
	outfit = { look = 109 },
	race = "venom",
	corpse = 6036,

	flees_below = 100,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ element = "energy", damage = { 0, 500 }, range = 7, missile = "energy" },
	},

	armor = 1, defense = 1,
})
