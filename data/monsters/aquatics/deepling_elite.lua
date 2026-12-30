monster("Deepling Elite", {
	health = 3200, experience = 3000, speed = 165,
	outfit = { look = 441 },
	corpse = 13713,
	prey = false,

	bestiary = {
		number = 862, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Fiehonja (Tanjis lair).",
	},

	flees_below = 15,
	avoids = { "energy", "poison" },
	side = "deepling", fights = { "player", "deathling" },

	says = { "Jakhn jeh kenh!!", "Jou wjill ajll djie!!", "Qjell afar gou jey!!!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "gold coin", count = 86 },
		{ "great health potion", chance = 25 },
		{ "eye of a deepling", chance = 25 },
		{ "deepling filet", chance = 25 },
		{ "vortex bolt", chance = 24.8, count = 5 },
		{ "deepling warts", chance = 24.4 },
		{ "great mana potion", chance = 24.2 },
		{ "deeptags", chance = 20.6 },
		{ "deepling ridge", chance = 19.5 },
		{ "small emerald", chance = 6.89, count = 2 },
		{ 3052, chance = 5.36 }, -- life ring
		{ "heavy trident", chance = 3.68 },
		{ "fish fin", chance = 2.3 },
		{ "warrior's shield", chance = 1.534 },
		{ "warrior's axe", chance = 0.82 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ice = 100, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, effect = "blood" },
		{ element = "physical", damage = { 0, 290 }, chance = 20, range = 7, missile = "large rock" },
	},

	armor = 45, defense = 45, mitigation = 2.18,
	defenses = {
		{ heals = { 150, 200 }, chance = 10, effect = "blue magic" },
	},
})
