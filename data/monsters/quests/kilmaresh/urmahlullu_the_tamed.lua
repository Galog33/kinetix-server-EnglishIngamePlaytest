monster("Urmahlullu the Tamed", {
	description = "Urmahlullu the Tamed",
	health = 512000, born_with = 300000, experience = 0, speed = 95,
	outfit = { look = 1197, head = 57, body = 75, legs = 38, feet = 86 },
	reward_boss = true,

	boss = { number = 1811, rank = "archfoe" },

	flees_below = 10,
	events = { "UrmahlulluChanges" },

	says = { "Not worth to be here!" },

	resists = { energy = 40, fire = 100 },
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
