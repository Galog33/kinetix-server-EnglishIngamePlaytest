monster("Deathling Spellsinger", {
	health = 7200, experience = 6400, speed = 155,
	outfit = { look = 1088 },
	corpse = 28851,

	bestiary = {
		number = 1677, class = "aquatic", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Ancient Ancestorial Grounds and Sunken Temple.",
	},

	prefers = { nearest = 100 },
	flees_below = 20, steady = 60,
	avoids = { "energy", "poison" },
	side = "deathling", fights = { "player", "deepling" },

	says = { 'BOQOL"°', 'QOL" VBOXCL°' },

	loot = {
		{ "platinum coin", chance = 86, count = 14 },
		{ "crystalline arrow", chance = 26, count = 25 },
		{ "small emerald", chance = 14.04, count = 14 },
		{ "deepling filet", chance = 12.47 },
		{ "deeptags", chance = 12.47 },
		{ "great health potion", chance = 9.13 },
		{ "deepling ridge", chance = 8.84 },
		{ "deepling warts", chance = 8.54 },
		{ "great mana potion", chance = 8.2 },
		{ "vortex bolt", chance = 6.38, count = 25 },
		{ "eye of a deepling", chance = 4.76 },
		{ "heavy trident", chance = 4.12 },
		{ "warrior's shield", chance = 3.09 },
		{ "fish fin", chance = 2.99 },
		{ "warrior's axe", chance = 2.95 },
		{ "small enchanted sapphire", chance = 2.22, count = 4 },
		{ 3052, chance = 2.01 }, -- life ring
		{ "necklace of the deep", chance = 0.2 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ice = 100, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, effect = "blood" },
		{ element = "physical", damage = { 200, 400 }, every = 4, chance = 15, range = 5, missile = "hunting spear" },
		{ element = "physical", damage = { 150, 300 }, every = 4, chance = 15, range = 5, missile = "large rock" },
		{ element = "holy", damage = { 400, 700 }, chance = 14, length = 8, effect = "holy area" },
	},

	armor = 72, defense = 72, mitigation = 1.88,
})
