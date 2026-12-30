monster("Tomb Servant", {
	health = 475, experience = 215, speed = 78,
	outfit = { look = 100 },
	race = "undead",
	corpse = 6029,
	prey = false,

	bestiary = {
		number = 708, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Horestis Tomb",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire", "energy" },

	says = { "Chaarr!!", "Ngl..Nglll...Gll" },

	loot = {
		{ "gold coin", chance = 82.35, count = 108 },
		{ 3115, chance = 49 }, -- bone
		{ "worm", chance = 25.325, count = 12 },
		{ "scarab coin", chance = 8.21 },
		{ "longsword", chance = 6.56 },
		{ "bone shield", chance = 5.3 },
		{ "rotten meat", chance = 2 },
		{ "half-digested piece of meat", chance = 1 },
		{ "fist on a stick", chance = 0.23 },
		{ "stone skin amulet", chance = 0.0653 },
	},

	resists = { earth = 100, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
		{ element = "life drain", damage = { 40, 55 }, chance = 20, range = 7, effect = "red magic" },
	},

	armor = 22, defense = 30, mitigation = 0.72,
})
