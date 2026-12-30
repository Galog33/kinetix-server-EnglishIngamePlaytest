monster("Draken Abomination", {
	health = 6250, experience = 4500, speed = 135,
	outfit = { look = 357 },
	race = "venom",
	corpse = 11667,
	pushes_creatures = false,

	bestiary = {
		number = 673, class = "dragon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Razachai including the Inner Sanctum.",
	},

	prefers = { nearest = 100 },
	steady = 70,
	avoids = { "energy" },

	says = { "Uhhhg!", "Gll", "Hmmnn!", "Aaag!" },

	loot = {
		{ "platinum coin", chance = 50.59, count = 8 },
		{ "meat", chance = 50.45, count = 4 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 47, count = 98 },
		{ "eye of corruption", chance = 12.11 },
		{ "scale of corruption", chance = 10.94 },
		{ "great mana potion", chance = 9.95, count = 3 },
		{ "ultimate health potion", chance = 9.4, count = 3 },
		{ "terra hood", chance = 8.73 },
		{ "tail of corruption", chance = 6.24 },
		{ "great spirit potion", chance = 4.905, count = 3 },
		{ "small topaz", chance = 2.9, count = 4 },
		{ "wand of voodoo", chance = 1.02 },
		{ "zaoan legs", chance = 0.78 },
		{ "zaoan armor", chance = 0.751 },
		{ "zaoan helmet", chance = 0.56 },
		{ "draken boots", chance = 0.54 },
		{ "bamboo leaves", chance = 0.36 },
		{ "shield of corruption", chance = 0.01 },
		{ "snake god's wristguard", chance = 0.01 },
	},

	resists = { energy = -5, earth = 100, fire = 100, ice = 5, holy = -5, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 420 } },
		{ element = "fire", damage = { 310, 630 }, chance = 10, length = 4, spread = 3, effect = "explosion hit" },
		{ "draken abomination curse", chance = 10, range = 5 },
		{ element = "death", damage = { 170, 370 }, chance = 15, length = 4, spread = 3, effect = "death area" },
		{ drunk = 9, chance = 15, range = 7, radius = 4, effect = "poison area", missile = "poison" },
		{ element = "physical", damage = 0, chance = 10, range = 7, radius = 3, effect = "poison hit" },
	},

	armor = 45, defense = 30, mitigation = 2.54,
	defenses = {
		{ heals = { 650, 700 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Death Blob", chance = 10 },
	},
})
