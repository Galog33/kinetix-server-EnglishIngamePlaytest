monster("Goldhanded Cultist", {
	health = 3000, experience = 2000, speed = 150,
	outfit = { look = 132, head = 114, body = 79, legs = 62, feet = 94, addons = 2 },
	corpse = 4240,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 1481, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Museum of Tibian Arts.",
	},

	steady = 95,
	avoids = { "poison" },

	says = { "Money, money, money!", "You can't ever be rich enough!" },

	loot = {
		{ 3031, chance = 41.43, count = 235 }, -- gold coin
		{ "golden brush", chance = 20 },
		{ "tiger eye", chance = 16.8 },
		{ "opal", chance = 11.43 },
		{ "green gem", chance = 5.71 },
		{ "yellow gem", chance = 5.71 },
		{ "golden backpack", chance = 4.29 },
		{ "gold ingot", chance = 2.86 },
		{ 2863, chance = 1.43 }, -- golden bag
		{ "platinum coin", chance = 0.828, count = 10 },
		{ 3040, chance = 0.034 }, -- gold nugget. ASSUMED(15.40): the chance
	},

	resists = { energy = 17, fire = 10, ice = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "life drain", damage = { 0, 150 }, every = 3, chance = 15, radius = 5, effect = "blood" },
		{ element = "mana drain", damage = { 0, 200 }, every = 3, chance = 10, effect = "energy loss" },
		{ element = "life drain", damage = { 0, 250 }, every = 1, chance = 15, range = 5, radius = 2, effect = "blood", aim = "target" },
	},

	armor = 30, defense = 20, mitigation = 1.22,
	defenses = {
		{ hastens = { by = 0.29, lasts = 6 }, chance = 30, effect = "red magic" },
	},
})
