monster("Crystal Wolf", {
	health = 750, experience = 275, speed = 160,
	outfit = { look = 391 },
	race = "undead",
	corpse = 12058,
	light = { level = 5, color = 179 },
	illusionable = true, prey = false,

	bestiary = {
		number = 740, class = "magical", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Shadowthorn",
	},

	prefers = { nearest = 100 },
	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = { "Aaaauuuuuooooooo!!", "Raaarrr!" },

	loot = {
		{ "gold coin", chance = 56, count = 52 },
		{ "meat", chance = 52, count = 4 },
		{ "shiver arrow", chance = 11, count = 10 },
		{ "hailstorm rod", chance = 7.4 },
		{ "shiny stone", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "wolf paw", chance = 3.7 },
		{ "crystalline armor", chance = 3.7 },
	},

	resists = { physical = -5, energy = -5, earth = 5, fire = 10, ice = 50, holy = 10, death = 10 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
		{ "crystal wolf wave", damage = { 60, 130 }, chance = 15 },
		{ element = "ice", damage = { 80, 150 }, chance = 15, range = 6, radius = 3, effect = "giant ice", missile = "small ice", aim = "target" },
		{ element = "mana drain", damage = { 25, 80 }, chance = 10, range = 7 },
	},

	armor = 19, defense = 20, mitigation = 1.05,
	defenses = {
		{ heals = { 15, 55 }, chance = 5, effect = "blue magic" },
	},
})
