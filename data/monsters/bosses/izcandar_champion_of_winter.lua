monster("Izcandar Champion of Winter", {
	description = "Izcandar Champion of Winter",
	health = 320000, experience = 6900, speed = 200,
	outfit = { look = 1137, head = 48, body = 38, legs = 48, feet = 48, addons = 3 },
	corpse = 6068, -- ASSUMED(15.40): the body of Izcandar the Banished, whose form this is
	boss = { number = 1701, rank = "nemesis" },
	reward_boss = true,

	says = { "Dream or nightmare?" },

	loot = {
		{ "Energy Bar" },
		{ "Gold Token", count = 2 },
		{ "Piggy Bank" },
		{ "Platinum Coin", count = 5 },
		{ "Silver Token", count = 2 },
		{ "Mysterious Remains" },
		{ "Yellow Gem", chance = 69.23, count = 2 },
		{ "Ultimate Spirit Potion", chance = 61.54, count = 20 },
		{ "Supreme Health Potion", chance = 53.85, count = 20 },
		{ "Ultimate Mana Potion", chance = 53.85, count = 14 },
		{ 3039, chance = 46.15 }, -- red gem
		{ 23529, chance = 38.46 }, -- Ring of Blue Plasma
		{ "Huge Chunk of Crude Iron", chance = 30.777 },
		{ "Chaos Mace", chance = 23.08 },
		{ "Bullseye Potion", chance = 23.08, count = 10 },
		{ 281, chance = 23.08 }, -- giant shimmering pearl
		{ "Royal Star", chance = 23.08, count = 100 },
		{ "Blue Gem", chance = 15.38 },
		{ "Mastermind Potion", chance = 15.38, count = 10 },
		{ "Skull Staff", chance = 15.38 },
		{ "green gem", chance = 10 },
		{ "gold ingot", chance = 9 }, -- ASSUMED(15.40): the chance
		{ "ice shield", chance = 7.8 }, -- ASSUMED(15.40): the chance
		{ "Berserk Potion", chance = 7.69, count = 10 },
		{ 23543, chance = 7.69 }, -- Collar of Green Plasma
		{ 23544, chance = 7.69 }, -- Collar of Red Plasma
		{ "Crystal Coin", chance = 7.69, count = 2 },
		{ "Ornate Locket", chance = 7.69 },
		{ "Pomegranate", chance = 7.69 },
		{ 23533, chance = 7.69 }, -- Ring of Red Plasma
		{ "Ring of the Sky", chance = 7.69 },
		{ "magic sulphur", chance = 5 },
		{ "violet gem", chance = 3.9 }, -- ASSUMED(15.40): the chance
		{ 23531, chance = 3.5 }, -- ring of green plasma. ASSUMED(15.40): the chance
		{ "Izcandar's Snow Globe", chance = 1.5 },
		{ "Winterblade", chance = 0.1, unique = true },
	},

	resists = { energy = 5, fire = -10, ice = 100, death = 10 },
	immune = { "paralysis", "invisibility", "freezing" },

	attacks = {
		{ "melee", damage = { 320, 750 } },
		{ element = "ice", damage = { 500, 850 }, chance = 10, radius = 6 },
		{ element = "drown", damage = { 300, 850 }, chance = 15, length = 8, spread = 3 },
		{ element = "mana drain", damage = { 444, 850 }, chance = 15, radius = 4, missile = "sudden death", aim = "target" },
		{ element = "death", damage = { 410, 850 }, chance = 15, length = 9 },
		{ element = "fire", damage = { 410, 850 }, chance = 15, length = 9 },
		{ element = "ice", damage = { 410, 850 }, chance = 15, length = 9 },
		{ element = "earth", damage = { 410, 850 }, chance = 20, radius = 3, missile = "earth" },
	},

	armor = 76, defense = 76,
	defenses = {
		{ heals = { 310, 640 }, chance = 10, effect = "blue magic" },
	},
})
