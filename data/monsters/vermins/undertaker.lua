monster("Undertaker", {
	health = 20100, experience = 13543, speed = 205,
	outfit = { look = 1551, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	race = "venom",
	corpse = 39295,

	bestiary = {
		number = 2269, class = "vermin", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Monster Graveyard",
	},

	prefers = { nearest = 100 },

	says = { "Hizzzzz!" },

	loot = {
		{ "Great Spirit Potion", chance = 30.66, count = 3 },
		{ "Undertaker Fangs", chance = 25.74 },
		{ "Crystal Coin", chance = 15.1, count = 3 },
		{ "Spider Silk", chance = 3.52 },
		{ "Terra Boots", chance = 3.39 },
		{ "Blue Crystal Shard", chance = 1.84 },
		{ "Relic Sword", chance = 1.65 },
		{ "Terra Legs", chance = 1.64 },
		{ "Necrotic Rod", chance = 1.4 },
		{ "Butterfly Ring", chance = 1.24 },
		{ "Wand of Voodoo", chance = 0.96 },
		{ "Violet Gem", chance = 0.85 },
	},

	resists = { physical = -15, energy = -10, earth = 10, holy = -5, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "death", damage = { 800, 1150 }, every = 4.5, chance = 47, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "earth", damage = { 600, 950 }, every = 3.65, chance = 30, radius = 2, effect = "poison hit", aim = "target" },
		{ "undertaker square explosion", damage = { 775, 900 }, every = 3, chance = 25, range = 4 },
		{ element = "earth", damage = { 1500, 2000 }, every = 5, chance = 40, range = 1, radius = 1, effect = "poison area", missile = "poison", aim = "target" },
		{ "root wave", chance = 5 },
	},

	armor = 77, defense = 110, mitigation = 2.22,
})
