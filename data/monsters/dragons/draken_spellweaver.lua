monster("Draken Spellweaver", {
	health = 5000, experience = 3100, speed = 168,
	outfit = { look = 340 },
	corpse = 10399,

	bestiary = {
		number = 618, class = "dragon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Zao Palace, Razachai, and Zzaion.",
	},

	prefers = { nearest = 100 },
	steady = 70,
	avoids = { "energy" },

	says = { "Zzzzzooom!", "Fissziss!", "Kazzzzzzuuum!" },

	loot = {
		{ "gold coin", count = 195 },
		{ "meat", chance = 26.94 },
		{ "platinum coin", chance = 23.8, count = 5 },
		{ "weaver's wandtip", chance = 18.45 },
		{ "small ruby", chance = 6.64, count = 5 },
		{ "great mana potion", chance = 5.35 },
		{ "draken sulphur", chance = 4.61 },
		{ "luminous orb", chance = 2.58 },
		{ "green gem", chance = 1.29 },
		{ "zaoan shoes", chance = 1.29 },
		{ "wand of inferno", chance = 1.11 },
		{ "focus cape", chance = 0.74 },
		{ "spellweaver's robe", chance = 0.74 },
		{ "zaoan legs", chance = 0.55 },
		{ "zaoan robe", chance = 0.37 },
		{ "ring of the sky", chance = 0.18 },
		{ "bamboo leaves", chance = 0.18 },
		{ "harness", chance = 0.03 },
		{ "draken trophy", chance = 0.01 },
	},

	resists = { physical = -10, energy = -10, earth = 100, fire = 100, ice = -10, holy = -5, death = 80 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 252 } },
		{ element = "fire", damage = { 240, 480 }, chance = 10, length = 4, spread = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 100, 250 }, chance = 10, range = 7, effect = "fire area", missile = "fire" },
		{ element = "energy", damage = { 150, 300 }, chance = 10, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "earth", damage = { 200, 380 }, chance = 10, radius = 4, effect = "poff", aim = "target" },
		{ "soulfire rune", chance = 10 },
		-- poison
		{ over_time = { condition = "poison", total = { 280, 360 }, every = 2 }, chance = 10, missile = "poison" },
	},

	armor = 25, defense = 25, mitigation = 1.35,
	defenses = {
		{ invisible = 10, chance = 10, effect = "red magic" },
		{ heals = { 270, 530 }, chance = 15, effect = "blue magic" },
	},
})
