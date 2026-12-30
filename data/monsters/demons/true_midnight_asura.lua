monster("True Midnight Asura", {
	health = 9000, experience = 8200, speed = 170,
	outfit = { look = 1068, body = 76, legs = 53, addons = 1 },
	corpse = 28617,

	bestiary = {
		number = 1621, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Asura Palace, Asura Vaults.",
	},

	prefers = { nearest = 100 },
	steady = 80,

	says = { "Death and darkness!", "Embrace the night!", "May night fall upon you!", "I will take you down with me." },

	loot = {
		{ 3035, chance = 90, count = 8 }, -- platinum coin
		{ 21975, chance = 21.8 }, -- peacock feather fan
		{ 21974, chance = 21.4 }, -- golden lotus brooch
		{ 5944, chance = 20.9 }, -- soul orb
		{ 6558, chance = 18.486 }, -- flask of demonic blood
		{ 239, chance = 17.964, count = 2 }, -- great health potion
		{ 6499, chance = 14.7 }, -- demonic essence
		{ "small enchanted amethyst", chance = 14.4, count = 3 },
		{ 3028, chance = 14.067, count = 3 }, -- small diamond
		{ 3029, chance = 11.421, count = 3 }, -- small sapphire
		{ 3017, chance = 9.054 }, -- silver brooch
		{ 3027, chance = 8.883, count = 2 }, -- black pearl
		{ 7368, chance = 8.289, count = 5 }, -- assassin star
		{ 3026, chance = 7.353, count = 2 }, -- white pearl
		{ 9057, chance = 7.308, count = 2 }, -- small topaz
		{ 3030, chance = 7.047, count = 2 }, -- small ruby
		{ 3032, chance = 6.975, count = 2 }, -- small emerald
		{ "crystal coin", chance = 5.184, count = 3 },
		{ "royal star", chance = 3.681, count = 3 },
		{ 3403, chance = 3.29 }, -- tribal mask
		{ 3069, chance = 3.249 }, -- necrotic rod
		{ "violet gem", chance = 2.39 },
		{ 7404, chance = 2.18 }, -- assassin dagger
		{ 3041, chance = 2.02 }, -- blue gem
		{ 3054, chance = 1.818 }, -- silver amulet
		{ 9058, chance = 1.8 }, -- gold ingot
		{ 21981, chance = 1.638 }, -- oriental shoes
		{ 8082, chance = 0.891 }, -- underworld rod
		{ 8061, chance = 0.837 }, -- skullcracker armor
		{ 3007, chance = 0.837 }, -- crystal ring
		{ 3567, chance = 0.81 }, -- blue robe
		{ 8074, chance = 0.81 }, -- spellbook of mind control
		{ 3037, chance = 0.81 }, -- yellow gem
	},

	resists = { energy = -10, earth = -10, fire = 10, ice = 10, holy = 30, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "death", damage = { 500, 650 }, chance = 20, range = 5, effect = "death area" }, --Death Missile
		{ element = "mana drain", damage = { 50, 280 }, chance = 10, range = 7 },
		{ element = "life drain", damage = { 100, 240 }, chance = 10, length = 8, effect = "purple energy" },
		{ element = "death", damage = { 500, 700 }, chance = 10, length = 8, effect = "black smoke" },
		{ slows = { by = 0.1, lasts = 30 }, chance = 15, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 75, defense = 55, mitigation = 3.45,
	defenses = {
		{ heals = { 50, 100 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},
})
