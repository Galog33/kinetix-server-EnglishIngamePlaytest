monster("Dragonling", {
	health = 2600, experience = 2200, speed = 230,
	outfit = { look = 505 },
	corpse = 16144,
	prey = false,

	bestiary = {
		number = 894, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Fury Dungeon and Goroma volcano (surface floor, inner volcano) only during the Fire from the Earth Mini World Change.",
	},

	flees_below = 900, steady = 70,

	shouts = { "FI?", "FCHHHHH", "SQUAWK!", "FIYAH" },

	loot = {
		{ "gold coin", chance = 37.5, count = 100 },
		{ "gold coin", chance = 37.5, count = 100 },
		{ "gold coin", chance = 37.5, count = 27 },
		{ "strong health potion", chance = 24.48, count = 2 },
		{ "strong mana potion", chance = 16.9, count = 2 },
		{ "blazing bone", chance = 12.41 },
	},

	resists = { physical = -5, energy = 5, earth = -10, fire = 100, ice = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 210 } },
		{ "dragonling wave", damage = { 120, 250 }, chance = 10 },
		{ element = "energy", damage = { 115, 180 }, chance = 20, radius = 3, effect = "purple energy" },
		{ element = "fire", damage = { 95, 150 }, chance = 20, radius = 3, effect = "explosion hit" },
		{ slows = { by = 0.7, lasts = 16 }, chance = 15, radius = 1, effect = "stun", missile = "explosion", aim = "target" },
	},

	armor = 58, defense = 25, mitigation = 1.46,
	defenses = {
		{ heals = { 100, 200 }, chance = 15, effect = "blue magic" },
	},
})
