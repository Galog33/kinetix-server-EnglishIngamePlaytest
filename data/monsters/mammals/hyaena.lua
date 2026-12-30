monster("Hyaena", {
	health = 60, experience = 20, speed = 98,
	outfit = { look = 94 },
	corpse = 6026,
	pushes_items = false, pushable = true, mana = 275, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 94, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Desert areas like those around Ankrahmun and Darashia.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 30,
	avoids = { "fire", "energy", "poison" },

	says = { "Grrrrrr", "Hou hou hou!" },

	loot = {
		{ "meat", chance = 30.86, count = 2 },
		{ "worm", chance = 50.13, count = 3 },
	},

	attacks = {
		{ "melee", damage = { 0, 20 } },
	},

	armor = 1, defense = 15, mitigation = 0.2,
})
