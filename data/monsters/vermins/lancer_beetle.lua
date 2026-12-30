monster("Lancer Beetle", {
	health = 400, experience = 275, speed = 133,
	outfit = { look = 348 },
	race = "venom",
	corpse = 10458,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 633, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Zao Wailing Widow Cave, Muggy Plains (during raid), Razzachai, Northern Zao Plantations, Northern Brimstone Bug Cave, Chyllfroest.",
	},

	prefers = { nearest = 100 },
	flees_below = 30,
	avoids = { "fire", "energy" },

	says = { "Crump!" },

	loot = {
		{ "gold coin", chance = 60, count = 61 },
		{ "gold coin", chance = 60, count = 79 },
		{ "lancer beetle shell", chance = 16.666 },
		{ "poisonous slime", chance = 8.333 },
		{ "lump of dirt", chance = 4.166 },
		{ "beetle necklace", chance = 0.888 },
		{ "small amethyst", chance = 0.247 },
	},

	resists = { earth = 100, ["life drain"] = 100, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 115 } },
		{ leaves = "poison field", chance = 10, radius = 4, effect = "poison area" },
		{ element = "life drain", damage = { 0, 90 }, chance = 15, length = 7, spread = 3, effect = "poison hit" },
		-- poison
		{ over_time = { condition = "poison", total = { 40, 80 }, every = 2 }, chance = 10, range = 7, missile = "poison" },
		{ "lancer beetle curse", chance = 5, range = 5 },
	},

	armor = 35, defense = 20, mitigation = 1.09,
	defenses = {
		{ invisible = 10, chance = 10, effect = "groundshaker" },
	},
})
