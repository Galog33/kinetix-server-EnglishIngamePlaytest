monster("Elite Pirat", {
	health = 20000, experience = 18000, speed = 100,
	outfit = { look = 534, head = 79, body = 79, legs = 94 },
	corpse = 17446,
	shy = true,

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

	resists = { ["life drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 210, 400 } },
		{ element = "physical", damage = { 80, 110 }, chance = 20, range = 7, missile = "whirling club" },
	},

	armor = 15, defense = 15,
})
