monster("Undead Mine Worker", {
	health = 65, experience = 45, speed = 77,
	outfit = { look = 33 },
	race = "undead",
	corpse = 5972,
	pushes_items = false, mana = 435, summonable = true, illusionable = true, pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 594, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "West of Edron in the Lost Mines.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Ahrrr... uhmmm... hmm...", "Grrr...", "Urrrgh... gnarrr..." },

	loot = {
		{ "gold coin", chance = 44.8, count = 10 },
		{ 3115, chance = 42 }, -- bone
		{ "mace", chance = 20.3 },
		{ "white mushroom", chance = 15.4, count = 3 },
		{ "brown mushroom", chance = 3.85 },
		{ 3264, chance = 2.09 }, -- sword
		{ "stone skin amulet", chance = 0.356 },
	},

	resists = { holy = -25, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "life drain", damage = { 7, 13 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 5, defense = 15, mitigation = 0.4,
})
