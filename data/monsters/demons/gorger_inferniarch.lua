monster("Gorger Inferniarch", {
	health = 9450, experience = 7180, speed = 160,
	outfit = { look = 1797 },
	race = "fire",
	corpse = 50010,

	bestiary = {
		number = 2604, class = "demon", kills = { 50, 500, 2500 }, points = 50, stars = 4,
		places = "Azzilon Castle.",
	},

	steady = 80,

	shouts = { "Kar Ath... Ul", "Rezzz Kor ... Urrrgh!" },

	loot = {
		{ "platinum coin", chance = 100, count = 24 },
		{ "small sapphire", chance = 4.01, count = 3 },
		{ "spiked squelcher", chance = 3.17 },
		{ "demonic core essence", chance = 2.57 },
		{ 3093, chance = 2.33 }, -- club ring
		{ "gorger antlers", chance = 1.73 },
		{ "mummified demon finger", chance = 0.971 },
		{ "demonic matter", chance = 0.464 },
		{ 3040, chance = 0.461 }, -- gold nugget
		{ 3053, chance = 0.443 }, -- time ring
	},

	resists = { ice = -10, energy = -5, death = 10, fire = 20, ["life drain"] = 100, ["mana drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 199, 503 } },
		{ "extended fire chain", damage = { 1, 400 }, every = 3, chance = 15, range = 7 },
		{ element = "death", damage = { 1, 500 }, chance = 10, effect = "reaper" },
		{ element = "death", damage = { 1, 500 }, chance = 20, radius = 6, effect = "black smoke" }, -- death ball
	},

	armor = 74, defense = 15, mitigation = 3.17,
	defenses = {
		{ heals = { 100, 150 }, chance = 5, effect = "blue magic" },
	},
})
