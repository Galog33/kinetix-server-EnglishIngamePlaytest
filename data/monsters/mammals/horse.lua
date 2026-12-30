monster("Horse", {
	health = 75, experience = 0, speed = 124,
	outfit = { look = 435 },
	pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 752, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1, occurrence = "rare",
		places = "South-east, east and north-east of Thais depending on the Horse Station World Change; one near Roswitha in Rathleton.",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 75,
	avoids = { "fire", "energy", "poison" },

	says = { "Weeeeheeeeeee", "*snort*", "*Weeeeheeeeaaa*" },

	armor = 2, defense = 5, mitigation = 0.08,
})
