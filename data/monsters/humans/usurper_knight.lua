monster("Usurper Knight", {
	health = 8200, experience = 6900, speed = 130,
	outfit = { look = 1316, head = 76, body = 57, legs = 76, feet = 95, addons = 1 },
	corpse = 33977,

	bestiary = {
		number = 1972, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Bounac, the Order of the Lion settlement.",
	},

	prefers = { nearest = 100 },
	side = "lion usurper", fights = { "player", "lion" },

	says = { "This town is ours now!", "Do you really think you can stand?", "You don't deserve Bounac!" },

	loot = {
		{ "platinum coin", chance = 89.725, count = 5 },
		{ "leather legs", chance = 27.06 },
		{ "meat", chance = 16.582 },
		{ "lion cloak patch", chance = 11.19 },
		{ "violet gem", chance = 6.002 },
		{ "gold ingot", chance = 5.799 },
		{ "lion crest", chance = 5.697 },
		{ "knight legs", chance = 5.29 },
		{ "great mana potion", chance = 4.68 },
		{ "blue gem", chance = 4.171 },
		{ "green gem", chance = 2.238 },
		{ 50152, chance = 0.959 }, -- collar of orange plasma
		{ "magma legs", chance = 0.61 },
	},

	resists = { physical = 15, fire = 10, ice = 20, holy = 15, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 }, effect = "blood" },
		{ element = "death", damage = { 150, 300 }, every = 6, chance = 14, radius = 3, effect = "death area" },
		{ element = "ice", damage = { 150, 400 }, every = 6, chance = 20, length = 4, effect = "ice attack" },
		{ "singlecloudchain", damage = { 200, 450 }, every = 8, chance = 17, range = 4 },
	},

	armor = 83, defense = 86, mitigation = 3.82,
	defenses = {
		{ heals = { 200, 550 }, every = 4, chance = 40, effect = "blue magic" },
	},
})
