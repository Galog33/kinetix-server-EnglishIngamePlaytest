monster("Shimmying Butterfly", {
	health = 20, experience = 0,
	speed = 160, -- ASSUMED(15.40): as other butterflies
	outfit = { look = 589 },
	race = "venom",
	corpse = 20187,
	pushable = true, hostile = false, pushes_creatures = false,

	avoids = { "fire", "energy" },

	says = { "Dance, endless dance, dance the endless.", "Sweet dreams, sweet, dreams!" },

	resists = { earth = 100, holy = -1 },
})
