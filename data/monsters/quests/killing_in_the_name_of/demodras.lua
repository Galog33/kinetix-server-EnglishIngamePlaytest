monster("Demodras", {
	description = "Demodras",
	health = 4500, experience = 6000, speed = 197,
	outfit = { look = 204 },
	corpse = 5984,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	flees_below = 300,

	shouts = { "I WILL SET THE WORLD ON FIRE!", "I WILL PROTECT MY BROOD!" },

	loot = {
		{ 3035, chance = 99.15, count = 10 }, -- platinum coin
		{ 5919 }, -- dragon claw
		{ 3732, chance = 25.65, count = 7 }, -- green mushroom
		{ 3029, chance = 12 }, -- small sapphire
		{ 238, chance = 9.5 }, -- great mana potion
		{ 7365, chance = 4.25, count = 5 }, -- onyx arrow
		{ 3061, chance = 0.85 }, -- life crystal
		{ 3450, chance = 19.65, count = 10 }, -- power bolt
		{ 3051, chance = 10.25 }, -- energy ring
		{ 239, chance = 9.5 }, -- great health potion
		{ 3386, chance = 1.7 }, -- dragon scale mail
		{ 3583, chance = 75.2, count = 10 }, -- dragon ham
		{ 5948, chance = 13.7 }, -- red dragon leather
		{ 2842, chance = 10.25 }, -- book (gemmed)
		{ 2903, chance = 6 }, -- golden mug
		{ 3280, chance = 1.7 }, -- fire sword
	},

	resists = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 160, 600 } },
		{ element = "fire", damage = { 250, 350 }, every = 3, chance = 20, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", every = 1, chance = 10, range = 7, radius = 6, missile = "fire", aim = "target" },
		{ element = "fire", damage = { 250, 550 }, every = 4, chance = 20, length = 8, spread = 3, effect = "fire area" },
	},

	armor = 45, defense = 25, mitigation = 1.99,
	defenses = {
		{ heals = { 400, 700 }, every = 1, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Dragon", every = 1, chance = 17 },
	},
})
