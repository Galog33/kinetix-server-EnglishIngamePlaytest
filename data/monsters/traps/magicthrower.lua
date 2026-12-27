monster("Magicthrower", {
	health = 100, experience = 18, speed = 0,
	outfit = { item = 2190 },
	race = "undead",
	pushes_items = false, hides_health = true,

	prefers = { nearest = 100 },
	flees_below = 100,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility", "bleeding" },

	attacks = {
		{ element = "earth", damage = { 0, 100 }, range = 7, missile = "poison" },
	},

	armor = 1, defense = 5, mitigation = 0.41,
})
