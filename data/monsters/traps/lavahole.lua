monster("Lavahole", {
	health = 1, experience = 0, speed = 0,
	outfit = { item = 391 },
	race = "undead",
	pushes_items = false, hides_health = true,

	prefers = { nearest = 100 },
	steady = 100,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ element = "fire", damage = { 0, 100 }, chance = 50, range = 7, effect = "fire area", missile = "fire" },
	},

	armor = 10, defense = 5,
})
