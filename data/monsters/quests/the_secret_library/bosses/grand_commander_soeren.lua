monster("Grand Commander Soeren", {
	description = "Grand Commander Soeren",
	health = 17000, experience = 12000, speed = 105,
	outfit = { look = 1071, head = 57, body = 96, legs = 76, feet = 105, addons = 2 },
	corpse = 28726,
	reward_boss = true,

	boss = { number = 1582, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	steady = 70,
	events = { "killingLibrary" },

	says = { "Flinch even once, and I will crush every fiber within you!", "The Falcon reigns supreme!" },

	loot = {
		{ "small enchanted amethyst", chance = 15, count = 3 },
		{ "platinum coin", chance = 50, count = 3 },
		{ "great health potion", chance = 50, count = 3 },
		{ "small ruby", chance = 12.7, count = 3 },
		{ "onyx arrow", chance = 30, count = 3 },
		{ "golden armor", chance = 1 },
		{ "green gem", chance = 1.3 },
		{ "damaged armor plates", chance = 1.8, count = 3 },
		{ "falcon crest", chance = 0.4, count = 3 },
		{ "patch of fine cloth", chance = 2.5 },
		{ "falcon coif", chance = 0.2 },
		{ "falcon bow", chance = 0.2 },
	},

	resists = { physical = 50, energy = 50, earth = 50, fire = 50, ice = 50, holy = -25, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 700 } },
		{ element = "physical", damage = { 200, 720 }, chance = 20, range = 7, missile = "royal spear" },
		{ element = "holy", damage = { 500, 1000 }, every = 1, chance = 14, length = 8, effect = "blocked hit" },
	},

	armor = 82, defense = 50,
	defenses = {
		{ heals = { 200, 650 }, chance = 20, effect = "blue magic" },
	},
})
