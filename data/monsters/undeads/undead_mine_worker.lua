monster("Undead Mine Worker", {
	health = 65, experience = 45, speed = 77,
	outfit = { look = 33 },
	race = "undead",
	corpse = 5972,
	mana = 435, summonable = true, illusionable = true, pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 594, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "West of Edron in the Lost Mines.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Ahrrr... uhmmm... hmm...", "Grrr...", "Urrrgh... gnarrr..." },

	loot = {
		{ "gold coin", chance = 73, count = 10 },
		{ 3115, chance = 42 }, -- bone
		{ 3264, chance = 3.85 }, -- sword
		{ "mace", chance = 26.9 },
		{ "white mushroom", chance = 15.4, count = 3 },
		{ "brown mushroom", chance = 3.85 },
	},

	resists = { holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "life drain", damage = { 7, 13 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 5, defense = 15, mitigation = 0.25,
})
