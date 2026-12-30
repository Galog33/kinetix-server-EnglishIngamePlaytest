monster("Smuggler", {
	health = 130, experience = 48, speed = 88,
	outfit = { look = 134, head = 95, legs = 113, feet = 115 },
	corpse = 18226,
	mana = 390, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 222, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Around Dark Cathedral, Tiquanda Bandit Caves, the Outlaw Camp, Tyrsung, Yalahar and Nargor.",
	},

	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "You saw something you shouldn't!", "I will silence you forever!" },

	loot = {
		{ 2920, chance = 30.2, count = 2 }, -- torch
		{ "gold coin", chance = 80, count = 10 },
		{ 3264, chance = 5 }, -- sword
		{ "knife", chance = 9.92 },
		{ "combat knife", chance = 4.4 },
		{ "short sword", chance = 10 },
		{ "leather helmet", chance = 10.05 },
		{ "leather legs", chance = 14.84 },
		{ "ham", chance = 10.2 },
		{ 7397, chance = 0.11 }, -- deer trophy
		{ "raspberry", chance = 5, count = 5 },
	},

	resists = { physical = -5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 60 } },
	},

	armor = 8, defense = 15, mitigation = 0.52,
})
