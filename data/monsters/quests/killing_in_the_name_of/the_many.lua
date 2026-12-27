monster("The Many", {
	description = "The Many",
	health = 5000, experience = 4000, speed = 130,
	outfit = { look = 121 },
	corpse = 6048,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	flees_below = 300,
	avoids = { "fire", "energy" },

	loot = {
		{ 3081, chance = 90 }, -- stone skin amulet
		{ 237, chance = 83, count = 5 }, -- strong mana potion
		{ 9302, chance = 80 }, -- sacred tree amulet
		{ 3369, chance = 79 }, -- warrior helmet
		{ 3029, chance = 77, count = 5 }, -- small sapphire
		{ 9058, chance = 60, count = 3 }, -- gold ingot
		{ 3436, chance = 53 }, -- medusa shield
		{ 9606, chance = 37 }, -- egg of the many
		{ 3392, chance = 20 }, -- royal helmet
		{ 3370, chance = 10 }, -- knight armor
	},

	resists = { energy = -10, earth = 100, ice = 50, holy = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 270 } },
		{ element = "earth", damage = { 65, 320 }, chance = 10, length = 8, spread = 3, effect = "biting plant" },
		{ slows = { by = 0.3, lasts = 15 }, chance = 25, range = 7, radius = 4, effect = "green rings", missile = "poison", aim = "target" },
		{ element = "ice", damage = { 100, 250 }, chance = 10, length = 8, spread = 3, effect = "energy loss" },
		{ element = "ice", damage = { 70, 155 }, chance = 10, range = 7, effect = "ice attack", missile = "ice" },
	},

	armor = 35, defense = 35, mitigation = 1.48,
	defenses = {
		{ heals = { 260, 407 }, chance = 20, effect = "blue magic" },
	},
})
