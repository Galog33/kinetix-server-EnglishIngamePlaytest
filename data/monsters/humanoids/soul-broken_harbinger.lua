monster("Soul-Broken Harbinger", {
	health = 6300, experience = 5800, speed = 210,
	outfit = { look = 1137, head = 85, body = 10, legs = 16, feet = 83, addons = 3 },
	corpse = 30134,

	bestiary = {
		number = 1734, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Court of Winter.",
	},

	avoids = { "fire", "energy" },

	says = { "I bring grave news!", "Huuu huuuu huuuu!" },

	loot = {
		{ "platinum coin", count = 12 },
		{ 30058, chance = 15.75, count = 3 }, -- ice flower
		{ "dream essence egg", chance = 13.7 },
		{ "elvish talisman", chance = 9.59 },
		{ "ice rapier", chance = 4.74 },
		{ "glacier shoes", chance = 3.77, count = 2 },
		{ "glacier kilt", chance = 3.24 },
		{ 23529, chance = 2.63 }, -- ring of blue plasma
		{ "knight legs", chance = 2.3 },
		{ "tower shield", chance = 1.85 },
		{ "crown shield", chance = 1.71 },
		{ "wood cape", chance = 1.71 },
		{ "spellbook of mind control", chance = 1.24 },
		{ 23543, chance = 0.68 }, -- collar of green plasma
	},

	resists = { energy = -5, fire = -30, ice = 55, death = 20 },
	reflects = { ice = 70 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "ice", damage = { 100, 300 }, every = 2.1, chance = 40, range = 5, radius = 1, effect = "ice area", aim = "target" },
		{ element = "ice", damage = { 100, 300 }, every = 2.6, chance = 30, length = 4, effect = "giant ice" },
		{ element = "ice", damage = { 250, 300 }, every = 3.1, chance = 20, radius = 3, effect = "ice area" },
	},

	armor = 76, defense = 40, mitigation = 3.31,
	defenses = {
		{ heals = { 200, 250 }, chance = 20, effect = "blue magic" },
	},
})
