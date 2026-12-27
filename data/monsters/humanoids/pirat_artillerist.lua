monster("Pirat Artillerist", {
	health = 2700, experience = 2800, speed = 100,
	outfit = { look = 1346, head = 126, body = 94, legs = 86, feet = 94, addons = 2 },
	corpse = 35372,
	shy = true,

	flees_below = 50, steady = 70,

	loot = {
		{ 3031, count = 120 }, -- gold coin
		{ 7642, count = 2 }, -- great spirit potion
		{ 35572, chance = 10 }, -- pirate coin
		{ 813, chance = 4.761 }, -- terra boots
		{ 813, chance = 4.761 }, -- terra boots
		{ 17812, chance = 5 }, -- ratana
		{ 17813, chance = 5 }, -- life preserver
		{ 17817, chance = 16.666 }, -- cheese cutter
		{ 17818, chance = 3.846 }, -- cheesy figurine
		{ 35596, chance = 11.111 }, -- mouldy powder
		{ 17820, chance = 14.285 }, -- soft cheese
		{ 17821, chance = 14.285 }, -- rat cheese
		{ 820, chance = 1.612 }, -- lightning boots
		{ 818, chance = 3.225 }, -- magma boots
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 140, 450 } },
		{ "corym vanguard wave", damage = { 50, 100 }, chance = 10 },
		{ element = "death", damage = { 40, 70 }, chance = 15, radius = 4, effect = "death area", aim = "target" },
	},

	armor = 65, defense = 65,
	defenses = {
		{ heals = { 30, 60 }, chance = 10, effect = "blue magic" },
	},
})
