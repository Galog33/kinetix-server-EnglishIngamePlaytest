monster("Chakoya Toolshaper", {
	health = 80, experience = 40, speed = 68,
	outfit = { look = 259 },
	corpse = 7320,
	mana = 305, convinceable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 328, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Inukaya, Chyllfroest, Chakoya Iceberg.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = { "Chikuva!", "Jinuma jamjam!", "Suvituka siq chuqua!", "Kiyosa sipaju!" },

	loot = {
		{ "gold coin", chance = 77.81, count = 20 },
		{ "mace", chance = 5.3 },
		{ "bone shield", chance = 0.72 },
		{ 3456, chance = 1.1 }, -- pick
		{ 3578, chance = 25.06, count = 2 }, -- fish
		{ "northern pike", chance = 0.07 },
		{ "rainbow trout", chance = 0.14 },
		{ "green perch", chance = 0.07 },
		{ "mammoth whopper", chance = 0.16 },
		{ 7441, chance = 0.45 }, -- ice cube
		{ "fireproof horn", chance = 0.39 },
	},

	resists = { energy = -15, fire = 40, ice = 100, holy = 10, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 35 } },
		{ element = "physical", damage = { 0, 45 }, chance = 10, range = 7, radius = 1, missile = "small stone", aim = "target" },
	},

	armor = 7, defense = 10, mitigation = 0.35,
})
