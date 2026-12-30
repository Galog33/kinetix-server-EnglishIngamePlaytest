monster("Flamethrower", {
	health = 100, experience = 18, speed = 0,
	outfit = { item = 2190 },
	race = "undead",
	pushes_items = false, hides_health = true,

	retarget = { every = 5, chance = 5 },
	prefers = { nearest = 100 },
	flees_below = 100,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ element = "fire", damage = { 0, 100 }, range = 7, missile = "fire" },
	},

	armor = 1, defense = 5, mitigation = 0.32,
})
