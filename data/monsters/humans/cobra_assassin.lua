monster("Cobra Assassin", {
	health = 8200, experience = 6980, speed = 140,
	outfit = { look = 1217, head = 2, body = 2, legs = 77, feet = 19, addons = 1 },
	corpse = 31547,

	bestiary = {
		number = 1775, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Cobra Bastion.",
	},

	prefers = { nearest = 100 },

	says = {
		"Hey, maybe you want to strike a deal... no?",
		"Stand and deliver! Your money... AND your life actually!",
		"You will not leave this place breathing!",
	},

	loot = {
		{ "platinum coin", count = 3 },
		{ "opal", chance = 32.2, count = 5 },
		{ "small emerald", chance = 27.5, count = 3 },
		{ "knife", chance = 22.8 },
		{ 3307, chance = 16.8 }, -- scimitar
		{ "cobra crest", chance = 14.8 },
		{ "protection amulet", chance = 13.8 },
		{ "bone sword", chance = 8.91 },
		{ "green crystal shard", chance = 6.61 },
		{ "heavy machete", chance = 6.5 },
		{ "machete", chance = 5.3 },
		{ "gold ingot", chance = 4.51 },
		{ "carlin sword", chance = 4.51 },
		{ "green crystal fragment", chance = 3.29 },
		{ "soul orb", chance = 1.97 },
		{ 23533, chance = 1.69 }, -- ring of red plasma
		{ "red crystal fragment", chance = 0.864 },
	},

	resists = { physical = 20, earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ "wave t", damage = { 300, 380 }, chance = 10 },
		{ element = "physical", damage = { 300, 500 }, chance = 15, radius = 4, effect = "explosion hit" },
		{ element = "physical", damage = { 300, 500 }, chance = 12, length = 5, effect = "blocked hit" },
	},

	armor = 81, defense = 81, mitigation = 3.54,
})
