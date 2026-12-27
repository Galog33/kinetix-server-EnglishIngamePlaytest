monster("Grave Robber", {
	health = 165, experience = 65, speed = 95,
	outfit = { look = 146, head = 57, body = 95, legs = 57, feet = 19, addons = 3 },
	corpse = 18130,
	mana = 435, convinceable = true, pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 867, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "Horestis Tomb.",
	},

	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 54.26, count = 38 },
		{ "axe", chance = 2.5 },
		{ "mace", chance = 1.7 },
		{ "iron helmet", chance = 0.5 },
		{ "brass armor", chance = 1.7 },
		{ "steel shield", chance = 0.5 },
		{ "nomad parchment", chance = 0.17 },
		{ "potato", chance = 5.68, count = 3 },
		{ "dirty turban", chance = 1.7 },
		{ "rope belt", chance = 7.51 },
	},

	resists = { physical = -10, fire = 20, ice = -10, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 90 } },
		-- poison
		{ over_time = { condition = "poison", total = { 100, 160 }, every = 2 }, chance = 15, range = 7, radius = 1, missile = "poison", aim = "target" },
	},

	armor = 7, defense = 15, mitigation = 0.38,
})
