monster("Gladiator", {
	health = 185, experience = 90, speed = 98,
	outfit = { look = 131, head = 78, body = 3, legs = 79, feet = 114 },
	corpse = 18126,
	mana = 470, convinceable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 527, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Trade Quarter, Arena and Zoo Quarter.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "You are no match for me!", "Feel my prowess.", "Fight!", "Take this!" },

	loot = {
		{ "gold coin", chance = 49.5, count = 30 },
		{ 3264, chance = 12.62 }, -- sword
		{ "mace", chance = 11.16 },
		{ "chain helmet", chance = 5.2 },
		{ "iron helmet", chance = 0.59 },
		{ "brass armor", chance = 2.75 },
		{ "steel shield", chance = 0.84 },
		{ "plate shield", chance = 9.95 },
		{ "meat", chance = 19 },
		{ "belted cape", chance = 0.34 },
	},

	resists = { physical = 5, holy = 10, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 90 } },
	},

	armor = 14, defense = 25, mitigation = 0.78,
	defenses = {
		{ hastens = { by = 0.215, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
