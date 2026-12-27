monster("Brimstone Bug", {
	health = 1300, experience = 900, speed = 120,
	outfit = { look = 352 },
	race = "venom",
	corpse = 11571,
	light = { level = 2, color = 66 },
	pushes_creatures = false,

	bestiary = {
		number = 674, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Beneath Razachai, Northern Zao Plantations, Brimstone Bug Cave, Chyllfroest, Krailos Spider Lair",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Chrrr!" },

	loot = {
		{ "gold coin", count = 200 },
		{ "small emerald", chance = 2.702, count = 4 },
		{ 3049, chance = 0.892 }, -- stealth ring
		{ "platinum amulet", chance = 0.11 },
		{ "magic sulphur", chance = 1.639 },
		{ "strong health potion", chance = 9.003 },
		{ "strong mana potion", chance = 9.025 },
		{ "poisonous slime", chance = 50 },
		{ "lump of earth", chance = 20 },
		{ "sulphurous stone", chance = 14.97 },
		{ "brimstone fangs", chance = 5.71 },
		{ "brimstone shell", chance = 10 },
	},

	resists = { physical = -10, energy = -10, earth = 100, fire = -10, ["life drain"] = 100, ice = -10, holy = -10, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 213 }, over_time = { condition = "poison", total = 400, every = 4 } },
		{ slows = { by = 0.6, lasts = 10 }, chance = 20, range = 7, effect = "death area", missile = "death" },
		{ element = "earth", damage = { 140, 310 }, chance = 5, radius = 6, effect = "small plants" },
		{ element = "mana drain", damage = { 130, 200 }, chance = 10, length = 6, spread = 3, effect = "poison hit" },
		{ "brimstone bug wave", damage = { 80, 120 }, chance = 15 },
	},

	armor = 38, defense = 25, mitigation = 1.18,
})
