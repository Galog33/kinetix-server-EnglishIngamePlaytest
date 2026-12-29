monster("Duskbringer", {
	health = 3550, experience = 2600, speed = 185,
	outfit = { look = 300, addons = 1 },
	race = "undead",
	corpse = 8127,
	prey = false,

	bestiary = {
		number = 581, class = "demon", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Magician Quarter (Yalahar) one floor down around the the lightbringer's basin",
	},

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 100 },
	steady = 80,
	avoids = { "energy", "poison" },

	says = { "Death!", "Come a little closer!", "The end is near!" },

	loot = {
		{ "midnight shard", chance = 10 },
	},

	resists = { physical = 10, energy = 10, earth = 80, fire = 40, ice = -10, holy = 30, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "physical", damage = { 0, 165 }, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "death", damage = { 350, 720 }, chance = 10, length = 8, effect = "death area" },
		{ element = "physical", damage = { 0, 300 }, chance = 15, length = 7, effect = "explosion" },
		{ element = "death", damage = { 225, 275 }, chance = 10, radius = 4, effect = "death area" },
	},

	armor = 42, defense = 42, mitigation = 1.04,
	defenses = {
		{ heals = { 130, 205 }, chance = 15 },
		{ hastens = { by = 0.45, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
