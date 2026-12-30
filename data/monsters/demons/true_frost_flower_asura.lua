monster("True Frost Flower Asura", {
	health = 4000, experience = 7069, speed = 150,
	outfit = { look = 1068, head = 9, legs = 86, feet = 9 },
	corpse = 28667,

	bestiary = {
		number = 1622, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Asura Palace, Asura Vaults",
	},

	prefers = { nearest = 100 },
	distance = 3, steady = 80,

	says = { "Welcome your frosty fate!", "May you freeze forever!", "Frost and fear!" },

	loot = {
		{ 3035, chance = 90, count = 8 }, -- platinum coin
		{ 21975, chance = 20 }, -- peacock feather fan
		{ 21974, chance = 19.7 }, -- golden lotus brooch
		{ 239, chance = 18.927, count = 2 }, -- great health potion
		{ 6558, chance = 17.811 }, -- flask of demonic blood
		{ 5944, chance = 16.803 }, -- soul orb
		{ 3032, chance = 14.4, count = 5 }, -- small emerald
		{ 6499, chance = 13.752, count = 3 }, -- demonic essence
		{ 3028, chance = 10.71, count = 3 }, -- small diamond
		{ 3029, chance = 9.873, count = 3 }, -- small sapphire
		{ 3027, chance = 9.324, count = 2 }, -- black pearl
		{ 3017, chance = 8.676 }, -- silver brooch
		{ "small enchanted sapphire", chance = 8.676, count = 3 },
		{ 7368, chance = 8.676, count = 5 }, -- assassin star
		{ 3026, chance = 7.758, count = 2 }, -- white pearl
		{ 9057, chance = 7.659, count = 2 }, -- small topaz
		{ 3030, chance = 7.2, count = 2 }, -- small ruby
		{ "crystal coin", chance = 6.642 },
		{ 3037, chance = 4.059 }, -- yellow gem
		{ "royal star", chance = 3.6, count = 3 },
		{ 3403, chance = 3.231 }, -- tribal mask
		{ "northwind rod", chance = 2.862 },
		{ 9058, chance = 2.142 }, -- gold ingot
		{ 3054, chance = 2.034 }, -- silver amulet
		{ 3567, chance = 1.386 }, -- blue robe
		{ 3041, chance = 1.044 }, -- blue gem
		{ 3067, chance = 0.927 }, -- hailstorm rod
		{ 8074, chance = 0.846 }, -- spellbook of mind control
		{ 21981, chance = 0.828 }, -- oriental shoes
		{ 3007, chance = 0.738 }, -- crystal ring
		{ 7404, chance = 0.657 }, -- assassin dagger
		{ 8061, chance = 0.657 }, -- skullcracker armor
	},

	resists = { energy = -10, earth = -10, fire = -10, ice = 100, holy = 30, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 75, 550 }, over_time = { condition = "freezing", total = 400, every = 4 } },
		{ element = "mana drain", damage = { 75, 300 }, chance = 10, range = 7 },
		{ element = "ice", damage = { 600, 820 }, every = 1, chance = 10, length = 8, effect = "ice tornado" },
		{ element = "life drain", damage = { 130, 330 }, chance = 10, length = 8, effect = "purple energy" },
		{ slows = { by = 0.1, lasts = 30 }, chance = 15, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 72, defense = 55, mitigation = 3.36,
	defenses = {
		{ heals = { 50, 100 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
