monster("Green Frog", {
	health = 25, experience = 0, speed = 160,
	outfit = { look = 224 },
	race = "venom",
	corpse = 6079,
	mana = 250, summonable = true, convinceable = true, illusionable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 267, class = "amphibic", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Meriana and other Shattered Isles, Port Hope caves, The Witches Cliff (only accessible during a quest).",
	},

	retarget = false,
	prefers = { nearest = 100 },
	distance = 6, flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	says = { "Ribbit!", "Ribbit! Ribbit!" },

	armor = 2, defense = 5, mitigation = 0.24,
})
