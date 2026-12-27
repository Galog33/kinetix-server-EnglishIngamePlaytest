monster("Husky", {
	health = 140, experience = 0, speed = 132,
	outfit = { look = 258 },
	corpse = 7316,
	mana = 420, summonable = true, convinceable = true, illusionable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 325, class = "mammal", kills = { 5, 10, 25 }, points = 1, stars = 0, occurrence = "uncommon",
		places = "Svargrond and Nibelor.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },
	events = { "HuskyDeath" },

	says = { "Yoooohuuuu!", "Grrrrrrr", "Ruff, ruff!" },

	armor = 1, defense = 5, mitigation = 0.13,
})
