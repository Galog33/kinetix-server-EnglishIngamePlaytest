monster("Draken Elite", {
	health = 5550, experience = 4750, speed = 166,
	outfit = { look = 362 },
	corpse = 11653,
	light = { level = 3, color = 161 },
	pushes_creatures = false,

	bestiary = {
		number = 672, class = "dragon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Razachai, including the Crystal Column chambers in the Inner Sanctum.",
	},

	retarget = { every = 5, chance = 10 },
	prefers = { nearest = 100 },

	says = { "For ze emperor!", "You will die zhouzandz deazhz!" },

	loot = {
		{ "cobra crown", chance = 0.00938 },
		{ "gold coin", chance = 97.22, count = 187 },
		{ "platinum coin", chance = 49.07, count = 8 },
		{ "meat", chance = 34.26 },
		{ "broken draken mail", chance = 17.7 },
		{ "broken slicer", chance = 25 },
		{ "ultimate health potion", chance = 9.27, count = 3 },
		{ "great mana potion", chance = 9.26, count = 3 },
		{ "draken sulphur", chance = 6.48 },
		{ "draken wristbands", chance = 14.2 },
		{ "small diamond", chance = 2.46, count = 4 },
		{ "zaoan legs", chance = 0.856 },
		{ "magic sulphur", chance = 1.85 },
		{ "draken boots", chance = 0.566 },
		{ "assassin dagger", chance = 0.93 },
		{ "twiceslicer", chance = 0.93 },
		{ "zaoan armor", chance = 0.65 },
		{ "zaoan sword", chance = 0.55 },
		{ "zaoan helmet", chance = 0.22 },
		{ "elite draken mail", chance = 0.11 },
		{ "blade of corruption", chance = 0.06 },
		{ "snake god's wristguard", chance = 0.04 },
		-- With no chance in Canary: cobra crown.
	},

	resists = { energy = 40, earth = 100, fire = 100, holy = 30, death = 30 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 354 } },
		{ element = "fire", damage = { 240, 550 }, chance = 10, length = 4, spread = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 200, 300 }, chance = 15, range = 7, effect = "fire area", missile = "fire" },
		{ element = "earth", damage = { 280, 410 }, chance = 15, radius = 4, effect = "poff", aim = "target" },
		{ "soulfire rune", chance = 10 },
		-- poison
		{ over_time = { condition = "poison", total = { 250, 320 }, every = 2 }, chance = 10, range = 7, missile = "poison" },
	},

	armor = 60, defense = 60, mitigation = 2.54,
	defenses = {
		{ heals = { 510, 600 }, chance = 15, effect = "blue magic" },
	},
})
