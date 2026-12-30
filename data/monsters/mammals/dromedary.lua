monster("Dromedary", {
	health = 45, experience = 0, speed = 57,
	outfit = { look = 404 },
	corpse = 12539,
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 733, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Ankrahmun near the way to Darashia, Ankrahmun near sea, around Darashia, Issavi.",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	distance = 4, flees_below = 45,
	avoids = { "fire", "energy", "poison" },

	says = { "Snort", "Grunt!" },

	loot = {
		{ "meat", chance = 36, count = 2 },
	},

	attacks = {
		{ "melee", damage = { 0, 8 } },
		{ drunk = 6, every = 4, chance = 5, range = 1, effect = "stun", missile = "explosion" },
	},

	armor = 4, defense = 5, mitigation = 0.24,
})
