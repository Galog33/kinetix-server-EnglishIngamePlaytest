monster("True Dawnfire Asura", {
	health = 8500, experience = 8100, speed = 180,
	outfit = { look = 1068, head = 114, body = 94, legs = 79, feet = 121, addons = 1 },
	corpse = 28664,

	bestiary = {
		number = 1620, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Asura Palace, Asura Vaults.",
	},

	prefers = { nearest = 100 },
	steady = 80,

	says = { "Fire and destruction!", "May the fire consume you!", "Encounter the flames of destiny!" },

	loot = {
		{ 3035, chance = 86, count = 12 }, -- platinum coin
		{ 6558, chance = 25.895, count = 3 }, -- flask of demonic blood
		{ 21974, chance = 22.4 }, -- golden lotus brooch
		{ 21975, chance = 21.5 }, -- peacock feather fan
		{ 6499, chance = 19.015 }, -- demonic essence
		{ 5944, chance = 17.32 }, -- soul orb
		{ 3032, chance = 15.489, count = 5 }, -- small emerald
		{ 238, chance = 14.242, count = 2 }, -- great mana potion
		{ 3030, chance = 10.225, count = 3 }, -- small ruby
		{ "small enchanted ruby", chance = 8.118, count = 3 },
		{ 9057, chance = 7.362, count = 2 }, -- small topaz
		{ 3028, chance = 6.45, count = 2 }, -- small diamond
		{ 3033, chance = 5.857, count = 2 }, -- small amethyst
		{ 3016, chance = 4.33 }, -- ruby necklace
		{ "crystal coin", chance = 4.016 },
		{ "royal star", chance = 3.483, count = 3 },
		{ 3039, chance = 3.268 }, -- red gem
		{ 21981, chance = 3.11 }, -- oriental shoes
		{ 3574, chance = 2.726 }, -- mystic turban
		{ 5911, chance = 2.64 }, -- red piece of cloth
		{ 3041, chance = 2.6 }, -- blue gem
		{ 3078, chance = 2.425 }, -- mysterious fetish
		{ 8043, chance = 1.892 }, -- focus cape
		{ 826, chance = 1.703 }, -- magma coat
		{ 3071, chance = 1.238 }, -- wand of inferno
		{ 6299, chance = 0.946 }, -- death ring
		{ 8074, chance = 0.533 }, -- spellbook of mind control
	},

	resists = { physical = -10, energy = -10, fire = 100, ice = -5, holy = -10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 700 }, over_time = { condition = "fire", total = 500, every = 4 } },
		{ element = "mana drain", damage = { 50, 300 }, chance = 10, range = 7 }, -- mana drain beam
		{ element = "fire", damage = { 450, 830 }, every = 1, chance = 15, length = 1, effect = "burning" }, -- fire missile
		{ element = "death", damage = { 550, 750 }, chance = 20, radius = 4, effect = "black smoke" }, -- death ball
		{ slows = { by = 0.2, lasts = 30 }, chance = 15, radius = 1, effect = "red magic", aim = "target" }, -- smoke berserk
	},

	armor = 77, defense = 55, mitigation = 3.45,
	defenses = {
		{ heals = { 50, 100 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
