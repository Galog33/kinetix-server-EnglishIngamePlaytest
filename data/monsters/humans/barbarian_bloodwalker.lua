monster("Barbarian Bloodwalker", {
	health = 305, experience = 195, speed = 118,
	outfit = { look = 255, head = 114, body = 113, legs = 132, feet = 94 },
	corpse = 18054,
	mana = 590, convinceable = true, pushes_creatures = false,

	bestiary = {
		number = 323, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Krimhorn, Bittermor, Ragnir, Arena and Zoo Quarter inside the Arena.",
	},

	steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = { "You can run but you can't hide" },
	shouts = { "YAAAHEEE!", "SLAUGHTER!", "CARNAGE!" },

	loot = {
		{ 2914, chance = 8.28 }, -- lamp
		{ "gold coin", chance = 55.31, count = 12 },
		{ "battle axe", chance = 5.91 },
		{ "halberd", chance = 6.74 },
		{ "chain helmet", chance = 10.52 },
		{ "chain armor", chance = 10.42 },
		{ "ham", chance = 4.9 },
		{ "beastslayer axe", chance = 0.38 },
		{ "red piece of cloth", chance = 0.54 },
		{ "shard", chance = 0.3 },
		{ "fur boots", chance = 0.1 },
		{ "health potion", chance = 0.98 },
	},

	resists = { physical = 10, energy = 10, earth = -5, ice = 50, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 240 } },
	},

	armor = 9, mitigation = 0.25,
	defenses = {
		{ hastens = { by = 0.24, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
