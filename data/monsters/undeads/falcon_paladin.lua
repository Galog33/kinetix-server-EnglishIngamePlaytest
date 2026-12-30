monster("Falcon Paladin", {
	health = 8500, experience = 6900, speed = 110,
	outfit = { look = 1071, head = 57, body = 96, legs = 38, feet = 105, addons = 2 },
	corpse = 28861,

	bestiary = {
		number = 1647, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Falcon Bastion.",
	},

	prefers = { nearest = 100 },
	steady = 70,

	says = { "Uuunngh!" },

	loot = {
		{ "platinum coin", chance = 90, count = 5 },
		{ "small diamond", chance = 41, count = 2 },
		{ "great spirit potion", chance = 41, count = 2 },
		{ "small emerald", chance = 40, count = 2 },
		{ "small amethyst", chance = 40, count = 2 },
		{ "assassin star", chance = 25.7, count = 10 },
		{ "small ruby", chance = 20.7, count = 3 },
		{ "small topaz", chance = 20.1, count = 3 },
		{ "onyx arrow", chance = 14, count = 15 },
		{ 3039, chance = 7.5 }, -- red gem
		{ "violet gem", chance = 5.88 },
		{ "green gem", chance = 4.88 },
		{ 281, chance = 2.29 }, -- giant shimmering pearl
		{ "damaged armor plates", chance = 1.12 },
		{ "falcon crest", chance = 0.73 },
		{ "golden armor", chance = 0.31 },
		{ "mastermind shield", chance = 0.31 },
		{ "stone skin amulet", chance = 0.0347 },
	},

	resists = { physical = 10, holy = -10, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "physical", damage = { 400, 550 }, chance = 50, range = 5, missile = "royal spear" },
		{ element = "physical", damage = { 200, 500 }, chance = 20, range = 5, missile = "bolt" },
		{ element = "energy", damage = { 350, 450 }, chance = 15, range = 7, radius = 2, effect = "energy hit", missile = "power bolt", aim = "target" },
		{ element = "energy", damage = { 250, 350 }, chance = 10, length = 5, effect = "purple energy" },
	},

	armor = 82, defense = 50, mitigation = 3.68,
})
