monster("Wild Fire Magic", {
	health = 1, experience = 0, speed = 105,
	race = "undead",
	pushable = true, hostile = false, pushes_items = false, pushes_creatures = false,

	flees_below = 1,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	defenses = {
		{ every = 0.1, radius = 1, effect = "yellow fireworks" },
	},
})
