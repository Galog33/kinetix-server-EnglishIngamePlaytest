monster("Killer Caiman", {
	health = 1500, experience = 900, speed = 93,
	outfit = { look = 358 },
	corpse = 10221,
	illusionable = true,

	bestiary = {
		number = 627, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Northern Zao Plantations, Souleater Mountains, Muggy Plains, Killer Caiman Cave in the Zao Steppe, Chyllfroest.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 80 },
		{ "ham", chance = 40.1 },
		{ "piece of crocodile leather", chance = 25.43, count = 2 },
		{ "small emerald", chance = 10.15, count = 5 },
		{ "obsidian lance", chance = 4.975 },
		{ "bunch of ripe rice", chance = 4.8, count = 2 },
		{ 281, chance = 1.13 }, -- giant shimmering pearl (green)
		{ "crocodile boots", chance = 0.51 },
	},

	resists = { physical = 10, energy = -5, earth = 20, ice = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 180 } },
	},

	armor = 35, defense = 35, mitigation = 0.6,
	defenses = {
		{ hastens = { by = 0.7, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
