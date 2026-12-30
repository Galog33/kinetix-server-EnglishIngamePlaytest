monster("Magma Crawler", {
	health = 4800, experience = 4250, speed = 230,
	outfit = { look = 492 },
	race = "fire",
	corpse = 15991,
	light = { level = 5, color = 200 },

	bestiary = {
		number = 885, class = "construct", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Warzone 2.",
	},

	retarget = { every = 4, chance = 5 },
	prefers = { nearest = 80, random = 20 },
	distance = 4, flees_below = 300,
	avoids = { "energy" },

	says = { "Crrroak!" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 99 },
		{ "blazing bone", chance = 12.22 },
		{ "magma clump", chance = 11.6 },
		{ "blazing bone", chance = 11.5 },
		{ "small diamond", chance = 8.8, count = 3 },
		{ "brown crystal splinter", chance = 8.5, count = 2 },
		{ "fiery heart", chance = 7.81 },
		{ "great health potion", chance = 7.27 },
		{ "green crystal fragment", chance = 7 },
		{ "great mana potion", chance = 6.5 },
		{ "crystalline arrow", chance = 5.95, count = 10 },
		{ "iron ore", chance = 4.28 },
		{ "wand of draconia", chance = 4.28 },
		{ "blue crystal shard", chance = 3.93 },
		{ "magma amulet", chance = 3.12 },
		{ "yellow piece of cloth", chance = 2.98 },
		{ "white piece of cloth", chance = 2.31 },
		{ "magma boots", chance = 1.82 },
		{ "fire sword", chance = 1.68 },
		{ 12600, chance = 1.675 }, -- coal
		{ 3051, chance = 1.65 }, -- energy ring
		{ "black shield", chance = 1.55 },
		{ "yellow gem", chance = 1.03 },
		{ "red piece of cloth", chance = 0.93 },
		{ "wand of everblazing", chance = 0.69 },
	},

	resists = { physical = 5, energy = 10, earth = 100, fire = 100, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 203 } },
		{ element = "death", damage = { 300, 1100 }, chance = 10, length = 8, effect = "death area" },
		{ "magma crawler wave", damage = { 290, 800 }, chance = 15 },
		{ "magma crawler soulfire", chance = 20 },
		{ "soulfire rune", chance = 10 },
		{ element = "fire", damage = { 140, 180 }, chance = 15, radius = 3, effect = "burning" },
		{ slows = { by = 0.8, lasts = 20 }, chance = 10, radius = 2, effect = "red magic" },
	},

	armor = 84, defense = 45, mitigation = 4.01,
	defenses = {
		{ invisible = 10, chance = 5, effect = "blue magic" },
	},
})
