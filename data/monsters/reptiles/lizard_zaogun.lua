monster("Lizard Zaogun", {
	health = 2955, experience = 1700, speed = 138,
	outfit = { look = 343 },
	corpse = 10367,
	pushes_creatures = false,

	bestiary = {
		number = 616, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Zzaion, Zao Palace, Muggy Plains, Zao Orc Land (in fort), Razzachai, Temple of Equilibrium.",
	},

	prefers = { nearest = 100 },

	says = { "Hissss!", "Cowardzz!", "Softzzkinzz from zze zzouzz!", "Zztand and fight!" },

	loot = {
		{ "gold coin", chance = 31.5, count = 100 },
		{ "gold coin", chance = 31.5, count = 100 },
		{ "gold coin", chance = 31, count = 68 },
		{ "small emerald", chance = 4.83, count = 5 },
		{ "platinum coin", chance = 48.9, count = 2 },
		{ "tower shield", chance = 1 },
		{ "lizard leather", chance = 14.36 },
		{ "lizard scale", chance = 12.52 },
		{ "strong health potion", chance = 1.9 },
		{ "great health potion", chance = 7, count = 3 },
		{ "red lantern", chance = 2.17 },
		{ "zaoan armor", chance = 0.53 },
		{ "zaoan shoes", chance = 1 },
		{ "zaoan legs", chance = 1.001 },
		{ "zaogun flag", chance = 8.28 },
		{ "zaogun shoulderplates", chance = 14.98 },
	},

	resists = { physical = 5, energy = 20, earth = 100, fire = 45, ice = 15, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 349 } },
		{ element = "earth", damage = { 220, 375 }, chance = 15, range = 7, radius = 1, effect = "poison area", missile = "poison", aim = "target" },
	},

	armor = 42, defense = 40, mitigation = 2.18,
	defenses = {
		{ heals = { 175, 275 }, chance = 10, effect = "green magic" },
	},
})
