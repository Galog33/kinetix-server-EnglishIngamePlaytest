monster("Crypt Defiler", {
	health = 185, experience = 70, speed = 95,
	outfit = { look = 146, head = 62, body = 132, legs = 42, feet = 75, addons = 3 },
	corpse = 18078,
	mana = 450, summonable = true, convinceable = true, pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 868, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "Horestis Tomb.",
	},

	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = {
		"I smell gold!",
		"You'll make a fine fake-mummy to be sold!",
		"Untold riches are awaiting me!",
		"I don't like competition!",
	},

	loot = {
		{ "gold coin", chance = 50.9, count = 39 },
		{ "axe", chance = 2.73 },
		{ "mace", chance = 1.8 },
		{ "iron helmet", chance = 0.45 },
		{ "brass armor", chance = 2.24 },
		{ "steel shield", chance = 0.45 },
		{ "nomad parchment", chance = 0.22 },
		{ "potato", chance = 4.84, count = 3 },
		{ "dirty turban", chance = 1.57 },
		{ "rope belt", chance = 4.04 },
	},

	resists = { physical = -10, fire = 20, ice = -10, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 90 } },
		{ element = "physical", damage = { 0, 40 }, chance = 15, range = 7, radius = 1, missile = "throwing star", aim = "target" },
	},

	armor = 6, defense = 15, mitigation = 0.41,
})
