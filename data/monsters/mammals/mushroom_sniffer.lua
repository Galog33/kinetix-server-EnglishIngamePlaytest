monster("Mushroom Sniffer", {
	health = 250, experience = 0, speed = 55,
	outfit = { look = 60 },
	corpse = 4116,
	pushes_items = false, pushable = true, illusionable = true, hostile = false, prey = false,

	bestiary = {
		number = 870, class = "mammal", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Truffels Garden.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	says = { "Sniff", "Oink", "Oink oink" },

	resists = { physical = 90, energy = 90, earth = 90, fire = 90, ice = 90, holy = 90, death = 90 },

	armor = 20, defense = 5, mitigation = 1.01,
})
