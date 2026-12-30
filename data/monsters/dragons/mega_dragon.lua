monster("Mega Dragon", {
	health = 7920, experience = 7180, speed = 170,
	outfit = { look = 1712 },
	corpse = 44663,

	bestiary = {
		number = 2459, class = "dragon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Nimmersatt's Breeding Ground",
	},

	prefers = { nearest = 100 },

	says = { "Just Look at me!", "I'll stare you down", "Let me have a look" },

	loot = {
		{ "Platinum Coin", chance = 50.78, count = 24 },
		{ "Nimmersatt's Seal", chance = 8.67 },
		{ "ultimate health potion", chance = 5.98 },
		{ 3039, chance = 5.3 },
		{ "Molten Dragon Essence", chance = 4.72 },
		{ "Prismatic Quartz", chance = 4.46 },
		{ "Rainbow Quartz", chance = 4.43, count = 2 },
		{ "ultimate mana potion", chance = 4.22 },
		{ 3041, chance = 4.03 },
		{ "Mega Dragon Heart", chance = 1.85 },
		{ "Violet Gem", chance = 1.47 },
		{ "Dragon Slayer", chance = 0.13 },
	},

	resists = { energy = -10, earth = -10, fire = 20, ice = 20, holy = -10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "physical", damage = { 250, 350 }, every = 2.5, chance = 15, range = 2, effect = "big scratch" },
		{ element = "fire", damage = { 250, 300 }, every = 2.5, chance = 20, length = 8, spread = 4, effect = "explosion hit" },
		{ element = "fire", damage = { 200, 300 }, every = 2.5, chance = 15, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "physical", damage = { 200, 350 }, every = 3, chance = 5, radius = 4, effect = "poff", aim = "target" },
		{ "death chain", damage = { 200, 350 }, every = 2.5, chance = 15, range = 7 },
	},

	armor = 76, defense = 76, mitigation = 3.13,
})
