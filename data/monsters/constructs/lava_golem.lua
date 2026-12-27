monster("Lava Golem", {
	health = 9000, experience = 7900, speed = 210,
	outfit = { look = 491 },
	race = "fire",
	corpse = 15988,
	light = { level = 10, color = 206 },
	pushes_items = false, prey = false,

	bestiary = {
		number = 884, class = "construct", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Warzone 2.",
	},

	retarget = false,
	prefers = { nearest = 80, random = 20 },
	avoids = { "energy" },

	says = { "Grrrrunt" },

	loot = {
		{ "gold coin", count = 199 },
		{ "platinum coin", count = 11 },
		{ "yellow gem", chance = 6.48 },
		{ 3039, chance = 1.18 }, -- red gem
		{ "wand of inferno", chance = 2.95 },
		{ "fire sword", chance = 1.71 },
		{ "fire axe", chance = 1.56 },
		{ "crown shield", chance = 1.18 },
		{ "iron ore", chance = 11.57 },
		{ "white piece of cloth", chance = 4.81 },
		{ "red piece of cloth", chance = 3.53 },
		{ "yellow piece of cloth", chance = 7.23 },
		{ "strong health potion", chance = 18.83, count = 2 },
		{ "strong mana potion", chance = 18.15, count = 2 },
		{ "great mana potion", chance = 16.03, count = 2 },
		{ "mana potion", chance = 20.72, count = 2 },
		{ "magma amulet", chance = 2.9 },
		{ "magma boots", chance = 2.65 },
		{ "magma coat", chance = 0.43 },
		{ "ultimate health potion", chance = 15.39 },
		{ "spellbook of mind control", chance = 0.45 },
		{ "fiery heart", chance = 13.51 },
		{ "wand of everblazing", chance = 1.39 },
		{ "violet crystal shard", chance = 6.2 },
		{ "green crystal splinter", chance = 13.99, count = 2 },
		{ "red crystal fragment", chance = 10.99 },
		{ "magma clump", chance = 15.37, count = 2 },
		{ "blazing bone", chance = 15.2 },
		{ "prismatic bolt", chance = 12.58, count = 5 },
	},

	resists = { physical = 30, energy = 30, earth = 100, fire = 100, ice = -5, death = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "fire", damage = { 350, 700 }, chance = 15, length = 8, effect = "fire attack" },
		{ "lava golem soulfire", chance = 15 },
		{ element = "fire", damage = { 220, 350 }, chance = 15, radius = 4, effect = "fire area", aim = "target" },
		{ slows = { by = 0.8, lasts = 30 }, chance = 10, length = 5, spread = 3, effect = "blocked hit" },
		{ element = "fire", damage = { 280, 350 }, chance = 30, radius = 3, effect = "burning" },
	},

	armor = 84, defense = 60, mitigation = 2.51,
})
