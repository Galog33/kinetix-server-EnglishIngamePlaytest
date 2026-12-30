monster("Wild Horse", {
	health = 75, experience = 0, speed = 124,
	outfit = { look = 393 },
	pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 730, class = "mammal", kills = { 2, 3, 5 }, points = 10, stars = 1, occurrence = "very rare",
		places = "Near the Thais Troll Cave entrance during the Horse Station World Change.",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 75,
	avoids = { "fire", "energy", "poison" },

	says = { "Weeeeheeeeeee", "*snort*", "*Weeeeheeeeaaa*" },

	armor = 2, defense = 5, mitigation = 0.08,
})
