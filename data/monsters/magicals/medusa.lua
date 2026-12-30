monster("Medusa", {
	health = 4500, experience = 4050, speed = 125,
	outfit = { look = 330 },
	corpse = 9607,

	bestiary = {
		number = 570, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Vandura Mountain (single spawn), Talahu (Medusa Cave), Deeper Banuta, Medusa Tower.",
	},

	retarget = { every = 4, chance = 20 },
	flees_below = 600, steady = 80,
	avoids = { "fire", "energy" },

	says = {
		"You will make sssuch a fine ssstatue!",
		"There isss no chhhanccce of essscape",
		"Are you tired or why are you moving thhat ssslow <chuckle>",
		"Jussst look at me!",
	},

	loot = {
		{ "gold coin", chance = 100, count = 190 },
		{ "platinum coin", chance = 74.81, count = 6 },
		{ "great mana potion", chance = 10, count = 2 },
		{ "strand of medusa hair", chance = 9.9 },
		{ "ultimate health potion", chance = 9.29, count = 2 },
		{ "terra amulet", chance = 4.06 },
		{ "small emerald", chance = 3.77, count = 4 },
		{ "medusa shield", chance = 3.04 },
		{ "knight armor", chance = 1.84 },
		{ "titan axe", chance = 1.16 },
		{ "terra mantle", chance = 0.87 },
		{ "sacred tree amulet", chance = 0.85 },
		{ "terra legs", chance = 0.42 },
		{ 8896, chance = 0.313 }, -- slightly rusted armor
	},

	resists = { energy = -10, earth = 100, fire = -10, ["life drain"] = 100, drown = 100, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 }, over_time = { condition = "poison", total = 840, every = 4 } },
		{ element = "life drain", damage = { 21, 350 }, chance = 20, range = 7, effect = "biting plant", missile = "earth" },
		{ element = "earth", damage = { 250, 500 }, chance = 15, length = 8, effect = "biting plant" },
		{ hastens = { by = 0, lasts = 10 }, chance = 25, radius = 7, effect = "poff", aim = "target" },
		{ becomes = { monster = "clay guardian", lasts = 3 }, chance = 1, range = 7, aim = "target" },
	},

	armor = 42, defense = 30, mitigation = 2.76,
	defenses = {
		{ heals = { 150, 300 }, chance = 25, effect = "blue magic" },
	},
})
