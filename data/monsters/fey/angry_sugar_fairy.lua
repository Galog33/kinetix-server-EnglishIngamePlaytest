monster("Angry Sugar Fairy", {
	health = 3000, experience = 3100, speed = 120,
	outfit = { look = 1747, head = 15, body = 6, legs = 53, feet = 93 },
	race = "undead",
	corpse = 48340,
	pushes_creatures = false,

	bestiary = {
		number = 2552, class = "fey", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Dessert Dungeons, Candy Carnival.",
	},

	distance = 4,
	avoids = { "fire" },

	says = {
		"Don't trample the beautiful sprinkles! That makes me angry!",
		"No sweet sugar jewellery for you, intruder!",
		"This is not the Candy Carnival! You should leave!",
	},

	loot = {
		{ "platinum coin", chance = 93.02, count = 11 },
		{ "small enchanted emerald", chance = 8.83, count = 4 },
		{ "wild flowers", chance = 7.41 },
		{ "small enchanted sapphire", chance = 5.86, count = 4 },
		{ "green crystal splinter", chance = 5.82 },
		{ "violet crystal shard", chance = 4.04 },
		{ "small enchanted ruby", chance = 3.84, count = 3 },
		{ "wand of cosmic energy", chance = 3.77 },
		{ "white pearl", chance = 2.71, count = 3 },
		{ "prismatic quartz", chance = 2.32 },
		{ "ruby necklace", chance = 1.89 },
		{ "wafer paper flower", chance = 1.65 },
		{ "spellbook of enlightenment", chance = 0.96 },
		{ "butterfly ring", chance = 0.76 },
		{ "milk chocolate coin", chance = 0.76, count = 10 },
		{ 3098, chance = 0.73 }, -- ring of healing
		{ "hibiscus dress", chance = 0.36 },
		{ 3040, chance = 0.23 }, -- gold nugget
	},

	resists = { energy = 40, earth = -10, fire = -5, ice = 10, holy = 10, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
		{ element = "physical", damage = { 100, 230 }, chance = 20, range = 6, effect = "ice attack", missile = "small ice" },
		{ element = "physical", damage = { 130, 280 }, chance = 20, range = 5, radius = 3, effect = "electric spark", missile = "energy", aim = "target" },
	},

	armor = 37, defense = 37, mitigation = 1.74,
	defenses = {
		{ heals = { 100, 200 }, chance = 25, effect = "cacao" },
	},
})
