monster("Deepling Scout", {
	health = 240, experience = 160, speed = 65,
	outfit = { look = 413 },
	corpse = 12684,

	bestiary = {
		number = 734, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Fiehonja, Sunken Mines near Dwarf Mines.",
	},

	flees_below = 50,
	avoids = { "energy", "poison" },
	side = "deepling", fights = { "player", "deathling" },

	says = {
		"Njaaarh!!",
		"Begjone, intrjuder!!",
		"Djon't djare stjare injo the eyes of the djeep!",
		"Ljeave this sjacred pljace while you cjan",
	},

	loot = {
		{ "gold coin", chance = 75, count = 50 },
		{ "hunting spear", chance = 15.185, count = 3 },
		{ 3052, chance = 2.127 }, -- life ring
		{ "rusted armor", chance = 0.925 },
		{ "heavy trident", chance = 0.505 },
		{ "eye of a deepling", chance = 0.31 },
		{ "fish fin", chance = 0.31 },
		{ "small emerald", chance = 0.121 },
		{ "flask of rust remover", chance = 0.111 },
	},

	resists = { energy = -10, earth = -10, fire = 100, drown = 100, ice = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 105 }, effect = "blood" },
		{ element = "drown", damage = { 0, 110 }, chance = 15, range = 7, effect = "energy loss", missile = "spear" },
	},

	armor = 7, defense = 10, mitigation = 0.56,
})
