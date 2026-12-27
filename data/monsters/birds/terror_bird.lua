monster("Terror Bird", {
	health = 300, experience = 150, speed = 106,
	outfit = { look = 218 },
	corpse = 6057,
	mana = 490, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 218, class = "bird", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Around Port Hope, Arena and Zoo Quarter in Yalahar, few on Zao steppes.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy", "poison" },

	says = { "Carrah! Carrah!", "Gruuuh Gruuuh." },
	shouts = { "CRAAAHHH!" },

	loot = {
		{ "gold coin", chance = 82.43, count = 30 },
		{ "meat", chance = 48.55, count = 3 },
		{ "terrorbird beak", chance = 10.31 },
		{ "worm", chance = 9.54, count = 3 },
		{ "colourful feather", chance = 3.09 },
		{ "health potion", chance = 0.69 },
		{ "seeds", chance = 0.28 },
		{ "feather headdress", chance = 0.1 },
	},

	resists = { energy = 20, earth = -10, fire = -10, ice = 20, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 90 } },
	},

	armor = 13, defense = 13, mitigation = 0.54,
})
