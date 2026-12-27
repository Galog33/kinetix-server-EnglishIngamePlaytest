monster("Frost Flower Asura", {
	health = 3500, experience = 4200, speed = 110,
	outfit = { look = 150, feet = 86, addons = 3 },
	corpse = 28807,

	bestiary = {
		number = 1619, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Asura Palace.",
	},

	prefers = { nearest = 100 },
	distance = 3, steady = 80,
	avoids = { "fire" },

	loot = {
		{ 3031, chance = 70.98, count = 100 }, -- gold coin
		{ 3035, chance = 80.5, count = 6 }, -- platinum coin
		{ 3567, chance = 0.68 }, -- blue robe
		{ 7368, chance = 6.64, count = 5 }, -- assassin star
		{ 3027, chance = 5.32 }, -- black pearl
		{ 3007, chance = 0.25 }, -- crystal ring
		{ 6558, chance = 19.65 }, -- flask of demonic blood
		{ 6499, chance = 15.85 }, -- demonic essence
		{ 3028, chance = 8.2 }, -- small diamond
		{ 3032, chance = 3.97 }, -- small emerald
		{ 3030, chance = 4.56 }, -- small ruby
		{ 3029, chance = 7.6, count = 3 }, -- small sapphire
		{ 9057, chance = 4.77 }, -- small topaz
		{ 239, chance = 12.08, count = 2 }, -- great health potion
		{ 3026, chance = 7.48 }, -- white pearl
		{ 7404, chance = 0.55 }, -- assassin dagger
		{ 3041, chance = 0.3 }, -- blue gem
		{ 9058, chance = 0.38 }, -- gold ingot
		{ 21974, chance = 19.65 }, -- golden lotus brooch
		{ 21981, chance = 0.34 }, -- oriental shoes
		{ 21975, chance = 17.28 }, -- peacock feather fan
		{ 8061, chance = 0.25 }, -- skullcracker armor
		{ 3017, chance = 5.79 }, -- silver brooch
		{ 3054, chance = 1.1 }, -- silver amulet
		{ 5944, chance = 19.52 }, -- soul orb
		{ 8074, chance = 0.42 }, -- spellbook of mind control
		{ 3403, chance = 3.38 }, -- tribal mask
		{ 3037, chance = 1.82 }, -- yellow gem
		{ 3067, chance = 19.52 }, -- hailstorm rod
		{ 8083, chance = 19.52 }, -- northwind rod
	},

	resists = { physical = -5, earth = -10, fire = -15, ice = 100, holy = 30, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 130, 440 } },
		{ element = "holy", damage = { 200, 230 }, every = 1.3, chance = 14, length = 8, effect = "ice tornado" },
		{ element = "ice", damage = 250, every = 1, chance = 9, range = 7, effect = "ice attack", missile = "small ice" },
	},

	armor = 56, defense = 30, mitigation = 1.62,
	defenses = {
		{ heals = { 90, 150 }, chance = 15, effect = "blue magic" },
	},
})
