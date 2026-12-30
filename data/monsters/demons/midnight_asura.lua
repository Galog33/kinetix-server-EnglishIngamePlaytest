monster("Midnight Asura", {
	health = 3100, experience = 3700, speed = 120,
	outfit = { look = 150, body = 114, legs = 90, feet = 90, addons = 1 },
	corpse = 21988,

	bestiary = {
		number = 1135, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Asura Palace.",
	},

	steady = 80,

	says = { "Death and Darkness!", "Embrace the night!", "May night fall upon you!" },

	loot = {
		{ 3031, chance = 100, count = 100 }, -- gold coin
		{ 3035, chance = 80.5, count = 6 }, -- platinum coin
		{ 6558, chance = 20.1 }, -- flask of demonic blood
		{ 5944, chance = 19.9 }, -- soul orb
		{ 21974, chance = 18.2 }, -- golden lotus brooch
		{ 21975, chance = 15.9 }, -- peacock feather fan
		{ 6499, chance = 15.1 }, -- demonic essence
		{ 239, chance = 12.1, count = 2 }, -- great health potion
		{ 7368, chance = 9.84, count = 5 }, -- assassin star
		{ 3026, chance = 8.53, count = 2 }, -- white pearl
		{ 3028, chance = 7.96, count = 3 }, -- small diamond
		{ 3029, chance = 7.81, count = 3 }, -- small sapphire
		{ 3017, chance = 5.1 }, -- silver brooch
		{ 3027, chance = 4.69, count = 2 }, -- black pearl
		{ 9057, chance = 4.53, count = 2 }, -- small topaz
		{ 3032, chance = 4.39, count = 2 }, -- small emerald
		{ 3030, chance = 4.37, count = 2 }, -- small ruby
		{ 3069, chance = 3.74 }, -- necrotic rod
		{ 3403, chance = 2.89 }, -- tribal mask
		{ 3054, chance = 1.73 }, -- silver amulet
		{ 3037, chance = 0.87 }, -- yellow gem
		{ 8082, chance = 0.76 }, -- underworld rod
		{ 3567, chance = 0.53 }, -- blue robe
		{ 3007, chance = 0.44 }, -- crystal ring
		{ 21981, chance = 0.39 }, -- oriental shoes
		{ 7404, chance = 0.35 }, -- assassin dagger
		{ 3041, chance = 0.29 }, -- blue gem
		{ 8061, chance = 0.18 }, -- skullcracker armor
		{ 8074, chance = 0.15 }, -- spellbook of mind control
		{ 9058, chance = 0.14 }, -- gold ingot
	},

	resists = { energy = -10, earth = -10, fire = 10, ice = 10, holy = 30, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 387 } },
		{ element = "mana drain", damage = { 0, 70 }, every = 3.3, chance = 10, range = 7 },
		{ element = "energy", damage = { 150, 200 }, every = 3.7, chance = 17, length = 5, effect = "purple energy" },
		{ element = "death", damage = { 150, 300 }, every = 4.1, chance = 27, length = 8, effect = "death area" },
		{ element = "death", damage = { 50, 200 }, every = 2.7, chance = 15, range = 5, missile = "sudden death" },
		{ element = "energy", damage = { 50, 100 }, every = 3.1, chance = 15, range = 1, missile = "energy" },
		{ slows = { by = 0.8, lasts = 15 }, chance = 20, radius = 1, effect = "sleep", missile = "explosion", aim = "target" },
	},

	armor = 55, defense = 55, mitigation = 2.54,
	defenses = {
		{ heals = { 50, 100 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
