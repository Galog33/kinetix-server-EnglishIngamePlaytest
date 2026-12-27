monster("Gorger Inferniarch", {
	health = 9450, experience = 7180, speed = 160,
	outfit = { look = 1797 },
	race = "fire",
	corpse = 50010,
	prey = false,

	bestiary = {
		number = 2604, class = "demon", kills = { 50, 500, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Azzilon Castle.",
	},

	steady = 80,

	shouts = { "Kar Ath... Ul", "Rezzz Kor ... Urrrgh!" },

	loot = {
		{ "platinum coin", chance = 5, count = 24 },
		{ "spiked squelcher", chance = 1.5 },
		{ 3053, chance = 0.8 }, -- time ring
		{ 3040, chance = 4.761 }, -- gold nugget
		{ "small sapphire", chance = 1.5, count = 3 },
		{ "demonic core essence", chance = 0.1 },
		{ "demonic matter", chance = 4.761 },
		{ 3093, chance = 1 }, -- club ring
		{ "gorger antlers", chance = 1 },
		{ "mummified demon finger", chance = 0.155 },
	},

	resists = { ice = -10, energy = -5, death = 10, fire = 20, ["life drain"] = 100, ["mana drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 199, 503 } },
		{ "extended fire chain", damage = { 1, 400 }, every = 3, chance = 15, range = 7 },
		{ element = "death", damage = { 1, 500 }, chance = 10, effect = "reaper" },
		{ element = "death", damage = { 1, 500 }, chance = 20, radius = 6, effect = "black smoke" }, -- death ball
	},

	armor = 74, defense = 15, mitigation = 1.99,
	defenses = {
		{ heals = { 100, 150 }, chance = 5, effect = "blue magic" },
	},
})
