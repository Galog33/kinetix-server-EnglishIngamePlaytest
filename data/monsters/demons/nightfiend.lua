monster("Nightfiend", {
	health = 2700, experience = 2100, speed = 112,
	outfit = { look = 556, addons = 1 },
	corpse = 18952,
	prey = false,

	bestiary = {
		number = 973, class = "demon", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Deep under Drefia.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	distance = 4,

	loot = {
		{ "gold coin", chance = 98.7, count = 148 },
		{ "platinum coin", chance = 32 },
		{ "vampire teeth", chance = 10 },
		{ 3030, chance = 8.28, count = 3 },
		{ "tooth file", chance = 7.64 },
		{ "blood preservation", chance = 6.05 },
		{ "strong mana potion", chance = 5 },
		{ "strong health potion", chance = 4.761 },
		{ 3098, chance = 1 }, -- ring of healing
		{ "emerald bangle", chance = 0.12 },
		{ 3039, chance = 0.055 }, -- red gem
		{ "vampire shield", chance = 0.05 },
	},

	resists = { physical = 10, energy = 10, earth = 100, fire = -5, ice = 20, holy = -8, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 45 } },
		{ element = "physical", damage = { 5, 40 }, every = 1, chance = 10, range = 7, missile = "throwing knife" },
	},

	armor = 46, defense = 11, mitigation = 2.27,
})
