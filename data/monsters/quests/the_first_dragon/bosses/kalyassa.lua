monster("Kalyassa", {
	description = "kalyassa",
	health = 10000, experience = 9000, speed = 175,
	outfit = { look = 947, head = 56, body = 113, legs = 19, feet = 95, addons = 3 },
	corpse = 5984,

	boss = { number = 1389, rank = "archfoe" },

	retarget = { every = 2, chance = 5 },
	flees_below = 800,

	loot = {
		{ 24941 }, -- horn of kalyassa
		{ 24938 }, -- dragon tongue
		{ 3035, chance = 99.08, count = 9 }, -- platinum coin
		{ 5948, chance = 98 }, -- red dragon leather
		{ 24937, chance = 80, count = 2 }, -- dragon blood
		{ 3583, chance = 75.23, count = 9 }, -- dragon ham
		{ 3450, chance = 51.3 }, -- power bolt
		{ 3051, chance = 25 }, -- energy ring
		{ 238, chance = 9.17 }, -- great mana potion
		{ 7365, chance = 8.84, count = 10 }, -- onyx arrow
		{ 3280, chance = 8.33 }, -- fire sword
		{ 239, chance = 8.26 }, -- great health potion
		{ 3392, chance = 4.29 }, -- royal helmet
		{ 3386, chance = 2.78 }, -- dragon scale mail
		{ "life crystal", chance = 2.02 },
	},

	resists = { physical = 10, fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 112, attack = 85 },
		{ element = "fire", damage = { 110, 495 }, chance = 20, range = 7, radius = 5, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 310, 495 }, chance = 15, length = 9, spread = 4, effect = "fire area" },
		{ element = "fire", damage = { 710, 895 }, chance = 15, length = 9, spread = 3, effect = "fire area" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 7, missile = "fire", aim = "target" },
	},

	armor = 45, defense = 70,
	defenses = {
		{ heals = { 400, 700 }, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Dragon Lord", chance = 20 },
	},
})
