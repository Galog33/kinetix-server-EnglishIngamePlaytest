monster("Two-Headed Turtle", {
	health = 5010, experience = 2930, speed = 170,
	outfit = { look = 1535 },
	corpse = 39212,
	pushes_creatures = false,

	bestiary = {
		number = 2258, class = "reptile", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Great Pearl Fan Reef",
	},

	retarget = false,
	prefers = {},

	says = { "Krk! Krk!" },
	shouts = { "BONK!" },

	loot = {
		{ "platinum coin", count = 8 },
		{ "great health potion", chance = 15.701 },
		{ "two-headed turtle heads", chance = 8.7 },
		{ "strong mana potion", chance = 13.373 },
		{ "hydrophytes", chance = 11 },
		{ 3115, chance = 6.388 }, -- bone
		{ "glacier shoes", chance = 4.65 },
		{ 281, chance = 3.582 }, -- giant shimmering pearl (green)
		{ "small tropical fish", chance = 3.582 },
		{ "coral brooch", chance = 2.6 },
		{ "silver brooch", chance = 2.507 },
		{ "lightning headband", chance = 2.11 },
		{ "knight legs", chance = 2 },
		{ "gemmed figurine", chance = 2.09 },
		{ "emerald bangle", chance = 1.373 },
		{ "terra amulet", chance = 1.373 },
		{ 3040, chance = 1.313 }, -- "gold nugget"
		{ "spellbook of enlightenment", chance = 1.3 },
		{ 3565, chance = 1.015 }, -- "cape"
		{ 10422, chance = 0.657 }, -- "clay lump"
		{ "white gem", chance = 0.418 },
	},

	resists = { energy = 10, earth = -20, fire = 50, ice = 50, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 300 } },
		{ element = "energy", damage = { 100, 300 }, every = 2.5, chance = 35, radius = 4, effect = "energy hit" },
		{ element = "life drain", damage = { 100, 300 }, chance = 35, radius = 3, effect = "ghostly bite", aim = "target" },
		{ element = "physical", damage = { 100, 300 }, every = 3, chance = 45, range = 1, radius = 1, effect = "explosion", aim = "target" },
	},

	armor = 72, defense = 72, mitigation = 2.02,
})
