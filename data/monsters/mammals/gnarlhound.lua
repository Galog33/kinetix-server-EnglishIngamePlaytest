monster("Gnarlhound", {
	health = 198, experience = 60, speed = 205,
	outfit = { look = 341 },
	corpse = 10333,
	pushable = true, mana = 465, summonable = true, convinceable = true, illusionable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 630, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Zao Steppe, Raging Mage Tower, Gnarlhound Caves. Four inaccessible ones can be seen in Telas's basement.",
	},

	flees_below = 15,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Gnarllll!", "Grrrrrr!" },

	loot = {
		{ "worm", chance = 49.4, count = 3 },
		{ "gold coin", chance = 48, count = 30 },
		{ "meat", chance = 39.075, count = 3 },
		{ "shaggy tail", chance = 25.55 },
	},

	attacks = {
		{ "melee", damage = { 0, 70 } },
	},

	armor = 10, defense = 10, mitigation = 0.4,
})
