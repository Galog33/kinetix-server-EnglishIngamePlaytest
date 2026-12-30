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

	says = { "Flinch even once, and I will crush every fiber within you!", "The Falcon reigns supreme!" },

	loot = {
		{ "small enchanted amethyst", chance = 100, count = 3 },
		{ "platinum coin", chance = 50, count = 3 },
		{ "great health potion", chance = 50, count = 3 },
		{ "onyx arrow", chance = 30, count = 3 },
		{ "small ruby", chance = 12.7, count = 3 },
		{ "patch of fine cloth", chance = 2.5 },
		{ "damaged armor plates", chance = 1.8, count = 3 },
		{ "green gem", chance = 1.3 },
		{ "golden armor", chance = 1 },
		{ "falcon crest", chance = 0.4, count = 3 },
		{ "falcon coif", chance = 0.2 },
		{ "falcon bow", chance = 0.2 },
		{ "mastermind shield", chance = 0.052 }, -- ASSUMED(15.40): the chance
		{ "violet gem", chance = 0.052 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 0.052 }, -- red gem. ASSUMED(15.40): the chance
		{ 281, chance = 0.052 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
		{ "small diamond", chance = 0.052, count = 2 }, -- ASSUMED(15.40): the chance
		{ "small amethyst", chance = 0.052, count = 2 }, -- ASSUMED(15.40): the chance
		{ "small emerald", chance = 0.052, count = 2 }, -- ASSUMED(15.40): the chance
		{ "small topaz", chance = 0.052, count = 2 }, -- ASSUMED(15.40): the chance
		{ "assassin star", chance = 0.052, count = 9 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 0.052, count = 3 }, -- ASSUMED(15.40): the chance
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
