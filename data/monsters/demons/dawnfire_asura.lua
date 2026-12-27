monster("Dawnfire Asura", {
	health = 2900, experience = 4100, speed = 140,
	outfit = { look = 150, head = 114, body = 94, legs = 78, feet = 79, addons = 1 },
	corpse = 21987,

	bestiary = {
		number = 1134, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Asura Palace.",
	},

	steady = 80,

	says = { "May the flames consume you!", "Encounter the flames of destiny!", "Fire and destruction!" },

	loot = {
		{ 3031, chance = 69.19, count = 100 }, -- gold coin
		{ 3035, chance = 84.14, count = 9 }, -- platinum coin
		{ 6558, chance = 20.91, count = 2 }, -- flask of demonic blood
		{ 238, chance = 8.59, count = 2 }, -- great mana potion
		{ 3033, chance = 3.14 }, -- small amethyst
		{ 3028, chance = 2.93 }, -- small diamond
		{ 3032, chance = 3.53 }, -- small emerald
		{ 3030, chance = 5.76 }, -- small ruby
		{ 9057, chance = 2.84 }, -- small topaz
		{ 3041, chance = 0.22 }, -- blue gem
		{ 6299, chance = 0.34 }, -- death ring
		{ 6499, chance = 10.66 }, -- demonic essence
		{ 8043, chance = 0.87 }, -- focus cape
		{ 21974, chance = 1.23 }, -- golden lotus brooch
		{ 826, chance = 0.57 }, -- magma coat
		{ 3078, chance = 1.16 }, -- mysterious fetish
		{ 3574, chance = 2.19 }, -- mystic turban
		{ 21981, chance = 0.31 }, -- oriental shoes
		{ 21975, chance = 11.11 }, -- peacock feather fan
		{ 5911, chance = 2.34 }, -- red piece of cloth
		{ 3016, chance = 0.8 }, -- ruby necklace
		{ 5944, chance = 14.56 }, -- soul orb
		{ 8074, chance = 0.08 }, -- spellbook of mind control
		{ 3071, chance = 0.91 }, -- wand of inferno
	},

	resists = { physical = -10, energy = -5, fire = 100, ice = -10, holy = -10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 269 } },
		{ element = "life drain", damage = { 100, 300 }, every = 3.7, chance = 17, length = 8, effect = "purple energy" },
		{ element = "death", damage = { 100, 350 }, every = 3.2, chance = 25, range = 5, radius = 4, effect = "death area", aim = "target" },
		{ element = "fire", damage = { 95, 180 }, every = 2.7, chance = 20, range = 3, missile = "fire" },
		{ slows = { by = 0.8, lasts = 15 }, chance = 20, radius = 1, effect = "sleep", missile = "explosion", aim = "target" },
	},

	armor = 48, defense = 55, mitigation = 1.46,
	defenses = {
		{ heals = { 50, 100 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
