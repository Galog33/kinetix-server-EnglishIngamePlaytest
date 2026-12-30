monster("Falcon Knight", {
	health = 9000, experience = 6300, speed = 110,
	outfit = { look = 1071, head = 57, body = 96, legs = 38, feet = 105, addons = 1 },
	corpse = 28621,

	bestiary = {
		number = 1646, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Falcon Bastion.",
	},

	prefers = { nearest = 100 },

	says = { "Mmmhaarrrgh!" },

	loot = {
		{ 3582, chance = 70.08, count = 8 }, -- ham
		{ "soul orb", chance = 35 },
		{ "great mana potion", chance = 33, count = 3 },
		{ "great health potion", chance = 33, count = 3 },
		{ "flask of demonic blood", chance = 30, count = 4 },
		{ "small amethyst", chance = 24.95, count = 3 },
		{ "assassin star", chance = 24.67, count = 10 },
		{ "small diamond", chance = 15.7, count = 3 },
		{ "small ruby", chance = 15.333, count = 3 },
		{ "small emerald", chance = 15.11, count = 3 },
		{ "onyx arrow", chance = 14.48, count = 15 },
		{ "small topaz", chance = 6.02, count = 3 },
		{ 281, chance = 3.64 }, -- giant shimmering pearl
		{ "titan axe", chance = 3 },
		{ "spiked squelcher", chance = 2.2 },
		{ "knight armor", chance = 1.98 },
		{ "falcon crest", chance = 1.25 },
		{ "war axe", chance = 1.23 },
		{ "violet gem", chance = 1.06 },
		{ "damaged armor plates", chance = 0.99 },
		{ "green gem", chance = 0.88 },
		{ "golden armor", chance = 0.84 },
		{ "mastermind shield", chance = 0.62 },
		{ "heavy mace", chance = 0.46 },
		{ 3481, chance = 0.37 }, -- closed trap
		{ 3019, chance = 0.1 }, -- demonbone amulet
		{ "stone skin amulet", chance = 0.0379 },
	},

	resists = { physical = 30, holy = -10, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 400, 500 }, chance = 18, radius = 2, effect = "groundshaker" },
		{ element = "holy", damage = { 290, 360 }, chance = 14, length = 5, effect = "blocked hit" },
	},

	armor = 86, defense = 86, mitigation = 3.78,
})
