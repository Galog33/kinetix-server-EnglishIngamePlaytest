monster("King Zelos", {
	description = "King Zelos",
	health = 480000, experience = 75000, speed = 212,
	outfit = { look = 1224 },
	race = "venom",
	corpse = 31611,
	reward_boss = true, shy = true,

	boss = { number = 1784, rank = "archfoe" },

	prefers = {},
	events = { "zelos_damage", "zelos_init", "grave_danger_death" },

	says = {
		"Feel the power of death unleashed!",
		"I will rule again and my realm of death will span the world!",
		"My lich-knights will conquer this world for me!",
	},

	loot = {
		{ "platinum coin", count = 5 },
		{ "crystal coin", chance = 50, count = 5 },
		{ "supreme health potion", chance = 45, count = 20 },
		{ "ultimate mana potion", chance = 42, count = 6 },
		{ "ultimate spirit potion", chance = 42, count = 14 },
		{ "bullseye potion", chance = 22, count = 10 },
		{ "berserk potion", chance = 22, count = 10 },
		{ "gold token", chance = 18, count = 3 },
		{ "silver token", chance = 25, count = 3 },
		{ "green gem", chance = 19 },
		{ 3039, chance = 18.5 }, -- red gem
		{ "yellow gem", chance = 18.5 },
		{ "giant sapphire", chance = 16.8 },
		{ 23543, chance = 15.2 }, -- collar of green plasma
		{ "magma coat", chance = 15.2 },
		{ "gold ingot", chance = 18 },
		{ "red tome", chance = 18.2 },
		{ 23529, chance = 12 }, -- ring of blue plasma
		{ 23533, chance = 12 }, -- ring of red plasma
		{ "young lich worm", chance = 5.5 },
		{ "mortal mace", chance = 1.3 },
		{ "golden hyaena pendant", chance = 1.1 },
		{ "bow of cataclysm", chance = 0.6 },
		{ "galea mortis", chance = 0.55 },
		{ "shadow cowl", chance = 0.53 },
		{ "toga mortis", chance = 0.5 },
		{ "death oyoroi", chance = 0.5 },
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
