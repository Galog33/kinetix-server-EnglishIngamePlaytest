monster("Fury", {
	health = 4100, experience = 4000, speed = 200,
	outfit = { look = 149, head = 94, body = 77, legs = 78, feet = 79, addons = 1 },
	corpse = 18118,

	bestiary = {
		number = 291, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Pits of Inferno (Apocalypse's Throne Room), The Inquisition Quest (The Shadow Nexus, Battlefield), Vengoth, Fury Dungeon, Oramond Fury Dungeon, The Extension Site, Grounds of Destruction and Halls of Ascension.",
	},

	prefers = { nearest = 100 },
	steady = 70,
	avoids = { "energy", "poison" },

	says = { "Ahhhhrrrr!", "Waaaaah!", "Caaarnaaage!", "Dieee!" },

	loot = {
		{ "gold coin", chance = 38, count = 69 },
		{ "flask of demonic blood", chance = 35, count = 3 },
		{ "gold coin", chance = 30, count = 100 },
		{ "gold coin", chance = 30, count = 100 },
		{ "jalapeno pepper", chance = 29.28, count = 4 },
		{ "demonic essence", chance = 22.5 },
		{ "soul orb", chance = 21.5 },
		{ "terra rod", chance = 20 },
		{ "great health potion", chance = 10.5 },
		{ "slightly rusted legs", chance = 9.87 },
		{ "small amethyst", chance = 8.19, count = 3 },
		{ "red piece of cloth", chance = 4 },
		{ "platinum coin", chance = 2.8, count = 4 },
		{ "noble axe", chance = 2 },
		{ "orichalcum pearl", chance = 1.5, count = 4 },
		{ "steel boots", chance = 0.79 },
		{ "assassin dagger", chance = 0.66 },
		{ 3007, chance = 0.41 }, -- crystal ring
		{ "golden legs", chance = 0.13 },
		{ "assassin star", chance = 0.101 },
		{ 6300, chance = 0.06 }, -- death ring
		{ "soul orb", chance = 0.05 },
	},

	resists = { physical = -10, energy = -10, earth = -10, fire = 100, ice = 5, holy = 30, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 510 } },
		{ element = "fire", damage = { 200, 300 }, chance = 10, length = 8, spread = 3, effect = "explosion" },
		{ element = "death", damage = { 120, 700 }, chance = 5, length = 8, spread = 3, effect = "blood" },
		{ element = "death", damage = { 120, 300 }, chance = 10, radius = 4, effect = "blood" },
		{ "fury skill reducer", chance = 5 },
		{ element = "life drain", damage = { 120, 300 }, chance = 10, radius = 3, effect = "hit area" },
		{ element = "death", damage = { 125, 250 }, chance = 10, range = 7, effect = "small clouds", missile = "sudden death" },
		{ slows = { by = 0.8, lasts = 30 }, chance = 15, range = 7, effect = "small clouds", missile = "sudden death" },
	},

	armor = 35, defense = 20, mitigation = 2.09,
	defenses = {
		{ hastens = { by = 0.8, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
