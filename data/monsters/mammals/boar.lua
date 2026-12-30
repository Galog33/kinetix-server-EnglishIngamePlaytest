monster("Boar", {
	health = 198, experience = 60, speed = 205,
	outfit = { look = 380 },
	corpse = 12321,
	pushes_items = false, pushable = true, mana = 465, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 693, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Forest around Outlaw Camp.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Grunt! Grunt!", "Grunt" },

	loot = {
		{ "gold coin", chance = 25, count = 20 },
		{ "haunch of boar", chance = 20, count = 2 },
	},

	attacks = {
		{ "melee", damage = { 0, 50 } },
	},

	armor = 10, defense = 35, mitigation = 0.4,
})
