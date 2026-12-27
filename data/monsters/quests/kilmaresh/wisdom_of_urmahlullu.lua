monster("Wisdom of Urmahlullu", {
	description = "Wisdom of Urmahlullu",
	health = 512000, born_with = 200000, experience = 0, speed = 95,
	outfit = { look = 1200, head = 57, body = 75, legs = 38, feet = 86 },
	reward_boss = true,

	boss = { number = 1811, rank = "archfoe" },

	distance = 4, flees_below = 10,
	events = { "UrmahlulluChanges" },

	says = { "How can you be that dumb?" },

	resists = { fire = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 1300 } },
		{ element = "fire", damage = { 500, 800 }, every = 3, chance = 20, radius = 4, effect = "fire area" },
		{ element = "fire", damage = { 550, 800 }, chance = 15, radius = 3, effect = "fire area" },
		{ element = "energy", damage = { 550, 800 }, chance = 20, radius = 3, effect = "energy hit", missile = "energy ball" },
		{ "urmahlulluring", damage = { 450, 600 }, chance = 18 },
	},

	armor = 84, defense = 84,
})
