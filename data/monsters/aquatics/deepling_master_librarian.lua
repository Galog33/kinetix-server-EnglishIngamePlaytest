monster("Deepling Master Librarian", {
	health = 1700, experience = 1900, speed = 115,
	outfit = { look = 443 },
	corpse = 13774,
	prey = false,

	bestiary = {
		number = 860, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Fiehonja.",
	},

	flees_below = 250, steady = 60,
	avoids = { "energy", "poison" },

	says = { "Jey obu giotja!!", "Mmmmmoooaaaaaahaaa!!", "QJELL AFAR GOU JEY!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", chance = 89, count = 3 },
		{ "spellsinger's seal", chance = 25 },
		{ "deepling filet", chance = 20 },
		{ "key to the Drowned Library", chance = 20 },
		{ "eye of a deepling", chance = 9.38 },
		{ 3578, chance = 9.09, count = 2 }, -- fish
		{ "small sapphire", chance = 8.44, count = 3 },
		{ "deepling staff", chance = 3.13 },
		{ 3052, chance = 3.2 }, -- life ring
		{ "fish fin", chance = 1.8 },
		{ "necklace of the deep", chance = 1.25 },
		{ "ornate crossbow", chance = 0.035 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ice = 100, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 210 }, effect = "blood" },
		{ element = "ice", damage = { 260, 450 }, chance = 10, length = 10, spread = 3, effect = "ice tornado" },
		{ element = "drown", damage = { 150, 280 }, chance = 20, radius = 4, effect = "bubbles", aim = "target" },
		{ element = "life drain", damage = { 80, 140 }, chance = 15, range = 7, effect = "small plants" },
		{ element = "mana drain", damage = { 60, 140 }, chance = 10, range = 7, effect = "small plants" },
		{ "deepling spellsinger skill reducer", chance = 10, range = 5 },
	},

	armor = 45, defense = 20, mitigation = 2.18,
	defenses = {
		{ heals = { 40, 80 }, chance = 15, effect = "blue magic" },
	},
})
