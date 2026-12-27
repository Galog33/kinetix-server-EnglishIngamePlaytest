monster("Jungle Moa", {
	health = 1300, experience = 1200, speed = 105,
	outfit = { look = 1534, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39208,

	bestiary = {
		number = 2257, class = "bird", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "All around Marapur",
	},

	prefers = { nearest = 100 },

	says = { "Kreeee. Kreeeee." },

	loot = {
		{ "Gold Coin", count = 227 },
		{ "Jungle Moa Claw", chance = 21.1 },
		{ "Meat", chance = 20.14 },
		{ "Cyan Crystal Fragment", chance = 11.41 },
		{ "Jungle Moa Feather", chance = 10.48, count = 2 },
		{ "Strong Mana Potion", chance = 9.86, count = 2 },
		{ "Jungle Moa Egg", chance = 8.35 },
		{ "Doublet", chance = 4.54 },
		{ "Spellbook of Enlightenment", chance = 1.79 },
	},

	resists = { physical = 10, energy = 10, earth = -5, ice = 10, death = -10 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 216 } },
		{ element = "energy", damage = { 80, 100 }, chance = 40, range = 5, missile = "energy" },
		{ element = "earth", damage = { 60, 140 }, chance = 15, range = 7, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "earth", damage = { 130, 170 }, chance = 10, length = 8, spread = 3, effect = "purple energy" },
	},

	armor = 30, defense = 110, mitigation = 1.04,
})
