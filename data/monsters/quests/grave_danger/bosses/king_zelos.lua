monster("King Zelos", {
	description = "King Zelos",
	health = 480000, experience = 75000, speed = 212,
	outfit = { look = 1224, addons = 3 },
	race = "venom",
	corpse = 31611,
	reward_boss = true, shy = true,

	boss = { number = 1784, rank = "archfoe" },

	prefers = {},

	says = {
		"Feel the power of death unleashed!",
		"I will rule again and my realm of death will span the world!",
		"My lich-knights will conquer this world for me!",
	},

	loot = {
		{ "crystal coin", chance = 100, count = 5 },
		{ "silver token", chance = 99.7, count = 3 },
		{ "gold token", chance = 73.4, count = 3 },
		{ "supreme health potion", chance = 58, count = 20 },
		{ "ultimate spirit potion", chance = 56, count = 14 },
		{ "ultimate mana potion", chance = 54.7, count = 6 },
		{ "bullseye potion", chance = 22, count = 10 },
		{ "berserk potion", chance = 22, count = 10 },
		{ "green gem", chance = 19 },
		{ 3039, chance = 18.5 }, -- red gem
		{ "yellow gem", chance = 18.5 },
		{ "gold ingot", chance = 18 },
		{ "crown armor", chance = 17.6 },
		{ "mastermind potion", chance = 15.9, count = { 10, 10 } },
		{ 23543, chance = 15.2 }, -- collar of green plasma
		{ "magma coat", chance = 15.2 },
		{ 23529, chance = 12 }, -- ring of blue plasma
		{ 23533, chance = 12 }, -- ring of red plasma
		{ "blue gem", chance = 11.3 },
		{ "terra mantle", chance = 10.7 },
		{ 23531, chance = 10.4 }, -- ring of green plasma
		{ 23542, chance = 10.2 }, -- collar of blue plasma
		{ 23544, chance = 9.34 }, -- collar of red plasma
		{ "lightning robe", chance = 7.97 },
		{ "red tome", chance = 7.69 },
		{ "glacier robe", chance = 6.59 },
		{ "violet gem", chance = 6.04 },
		{ "young lich worm", chance = 5.5 },
		{ "ancient liche bone", chance = 5.49 },
		{ "rotten heart", chance = 4.4 },
		{ "giant sapphire", chance = 4.12 },
		{ "white piece of cloth", chance = 3.07, count = 4 },
		{ "giant emerald", chance = 3.02 },
		{ "magic sulphur", chance = 3.02 },
		{ "flask of warrior's sweat", chance = 3.02 },
		{ "boots of haste", chance = 2.68 },
		{ "abyss hammer", chance = 2.11 },
		{ "huge chunk of crude iron", chance = 1.84 },
		{ "giant ruby", chance = 1.34 },
		{ "mortal mace", chance = 1.3 },
		{ "ornate locket", chance = 1.11 },
		{ "golden hyaena pendant", chance = 1.1 },
		{ 5884, chance = 0.69 }, -- spirit container
		{ "bar of gold", chance = 0.665 },
		{ "bow of cataclysm", chance = 0.6 },
		{ "galea mortis", chance = 0.55 },
		{ "cobra crown", chance = 0.549 },
		{ "shadow cowl", chance = 0.53 },
		{ "toga mortis", chance = 0.5 },
		{ "death oyoroi", chance = 0.5 },
		{ "gemmed figurine", chance = 0.443 },
	},

	resists = { physical = 10, energy = 3, fire = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 900, 2700 } },
		{ element = "fire", damage = { 1200, 3200 }, chance = 15, length = 8, effect = "burning" },
		{ element = "life drain", damage = { 600, 1600 }, chance = 10, length = 8, effect = "small clouds" },
		{ element = "death", damage = { 1200, 1500 }, chance = 30, radius = 6, effect = "death area" },
		{ "king zelos hex beam", damage = { 1700, 2000 }, chance = 20 },
	},

	armor = 130, defense = 130,
	defenses = {
		{ heals = { 1450, 5350 }, chance = 15, effect = "blue magic" },
	},
})
