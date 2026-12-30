monster("Lizard Sentinel", {
	health = 265, experience = 160, speed = 90,
	outfit = { look = 114 },
	corpse = 6040,
	pushable = true, mana = 560, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 114, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Chor, Zzaion and Foreigner Quarter.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 10,
	avoids = { "fire", "energy" },

	says = { "Tssss!" },

	loot = {
		{ "gold coin", chance = 89, count = 80 },
		{ "spear", chance = 8.75, count = 3 },
		{ "chain armor", chance = 8.56 },
		{ "scale armor", chance = 7.73 },
		{ "hunting spear", chance = 4.7 },
		{ "lizard scale", chance = 2.11 },
		{ "lizard leather", chance = 2.04 },
		{ "halberd", chance = 1.53 },
		{ "health potion", chance = 1.37 },
		{ "obsidian lance", chance = 1.12 },
		{ "sentinel shield", chance = 0.32 },
		{ "small diamond", chance = 0.19 },
	},

	resists = { energy = 10, earth = 100, fire = -10, ice = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 45 } },
		{ element = "physical", damage = { 0, 70 }, chance = 30, range = 7, missile = "spear" },
	},

	armor = 17, defense = 15, mitigation = 0.97,
})
