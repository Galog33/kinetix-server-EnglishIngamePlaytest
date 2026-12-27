monster("Gorgo", {
	description = "Gorgo",
	health = 4500, experience = 7000, speed = 140,
	outfit = { look = 330 },
	corpse = 9607,
	reward_boss = true,

	retarget = { every = 4, chance = 20 },
	flees_below = 600, steady = 80,
	avoids = { "fire", "energy" },

	loot = {
		{ 3436 }, -- medusa shield
		{ 3035, count = 20 }, -- platinum coin
		{ 10309 }, -- strand of medusa hair
		{ 238, chance = 87, count = 2 }, -- great mana potion
		{ 9302, chance = 60 }, -- sacred tree amulet
		{ 7643, chance = 60, count = 2 }, -- ultimate health potion
		{ 3032, chance = 46.47, count = 4 }, -- small emerald
		{ 814, chance = 46.47 }, -- terra amulet
		{ 811, chance = 46.47 }, -- terra mantle
		{ 812, chance = 33.3 }, -- terra legs
		{ 7413, chance = 33.3 }, -- titan axe
	},

	resists = { energy = -10, earth = 100, fire = -5, ["life drain"] = 100, drown = 100, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 }, over_time = { condition = "poison", total = 42, every = 4 } },
		{ element = "life drain", damage = { 21, 350 }, chance = 20, range = 7, effect = "biting plant", missile = "earth" },
		{ element = "earth", damage = { 250, 500 }, chance = 15, length = 8, spread = 3, effect = "biting plant" },
		{ hastens = { by = 0, lasts = 10 }, chance = 25, radius = 7, effect = "poff", aim = "target" },
		{ becomes = { monster = "clay guardian", lasts = 3 }, chance = 1, range = 7, aim = "target" },
	},

	armor = 30, defense = 30, mitigation = 1.94,
	defenses = {
		{ heals = { 150, 300 }, chance = 25, effect = "blue magic" },
	},
})
