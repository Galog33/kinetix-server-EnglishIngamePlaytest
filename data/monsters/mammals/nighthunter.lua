local beast = {
	health = 19200, experience = 13600, speed = 205,
	outfit = { look = 1552, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39299,

	bestiary = {
		number = 2270, class = "mammal", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Monster Graveyard",
	},

	prefers = { nearest = 100 },

	says = { "Shriiiiek! Shriiiiek!" },

	loot = {
		{ "Crystal Coin", chance = 34.19 },
		{ "Nighthunter Wing", chance = 24.37, count = 2 },
		{ "Ultimate Health Potion", chance = 12.64, count = 3 },
		{ "Red Crystal Fragment", chance = 3.98 },
		{ "Green Crystal Shard", chance = 3.67 },
		{ "Cyan Crystal Fragment", chance = 3.08 },
		{ "Yellow Gem", chance = 2.94 },
		{ "Crystal Sword", chance = 1.59 },
		{ "Warrior's Axe", chance = 1.4 },
		{ "Spellbook of Mind Control", chance = 0.96 },
		{ "Stone Skin Amulet", chance = 0.85 },
	},

	resists = { physical = -10, energy = -5, earth = 15, ice = -5, holy = -15, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 700 } },
		{ element = "earth", damage = { 950, 1300 }, every = 3.5, chance = 35, range = 1, radius = 1, effect = "poison area", missile = "poison", aim = "target" },
		{ "nighthunter wave", damage = { 600, 775 }, every = 5, chance = 25 },
	},

	armor = 81, defense = 85, mitigation = 3.64,
}

monster("Nighthunter", beast)
monster("Nighthunter (Primal)", include("primal").beast(beast))
