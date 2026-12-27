monster("Angry Demon", {
	health = 8200, experience = 6000, speed = 128,
	outfit = { look = 35 },
	race = "fire",
	corpse = 5995,

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	steady = 70,

	says = { "Your soul will be mine!", "Your resistance is futile!" },
	shouts = { "CHAMEK ATH UTHUL ARAK!", "I SMELL FEEEEAAAAAR!", "MUHAHAHA" },

	loot = {
		{ "purple tome", chance = 1.18 },
		{ "gold coin", chance = 60, count = 100 },
		{ "platinum coin", chance = 60, count = 6 },
		{ "small emerald", chance = 9.69, count = 5 },
		{ "small amethyst", chance = 7.25, count = 5 },
		{ "small ruby", chance = 7.43, count = 5 },
		{ "small topaz", chance = 7.47, count = 5 },
		{ 3039, chance = 2.22 }, -- red gem
		{ "demonic essence", chance = 14.63 },
		{ "talon", chance = 3.43 },
		{ "might ring", chance = 1.89 },
		{ 3049, chance = 2.17 }, -- stealth ring
		{ "platinum amulet", chance = 0.68 },
		{ "orb", chance = 2.854 },
		{ "gold ring", chance = 1.05 },
		{ 3098, chance = 1.99 }, -- ring of healing
		{ "giant sword", chance = 1.98 },
		{ "ice rapier", chance = 1.55 },
		{ "golden sickle", chance = 1.44 },
		{ "fire axe", chance = 4.03 },
		{ "devil helmet", chance = 1.18 },
		{ "golden legs", chance = 0.44 },
		{ "magic plate armor", chance = 0.13 },
		{ "mastermind shield", chance = 0.48 },
		{ "demon shield", chance = 0.74 },
		{ "fire mushroom", chance = 19.66, count = 6 },
		{ "demon horn", chance = 14.92 },
		{ "assassin star", chance = 12.55, count = 10 },
		{ "demonrage sword", chance = 0.07 },
		{ 7393, chance = 0.09 }, -- demon trophy
		{ "great mana potion", chance = 22.22, count = 3 },
		{ "ultimate health potion", chance = 19.54, count = 3 },
		{ "great spirit potion", chance = 18.51, count = 3 },
	},

	resists = { physical = 25, energy = 50, earth = 40, fire = 100, ["life drain"] = 100, drown = 100, ice = -12, holy = -12, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		-- {name ="melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -520},
		-- {name ="combat", interval = 2000, chance = 10, type = COMBAT_MANADRAIN, minDamage = 0, maxDamage = -120, range = 7, target = false},
		-- {name ="combat", interval = 2000, chance = 20, type = COMBAT_FIREDAMAGE, minDamage = -150, maxDamage = -250, range = 7, radius = 7, shootEffect = CONST_ANI_FIRE, effect = CONST_ME_FIREAREA, target = true},
		-- {name ="firefield", interval = 2000, chance = 10, range = 7, radius = 1, shootEffect = CONST_ANI_FIRE, target = true},
		-- {name ="combat", interval = 2000, chance = 10, type = COMBAT_LIFEDRAIN, minDamage = -300, maxDamage = -490, length = 8,spread = 03, effect = CONST_ME_PURPLEENERGY, target = false},
		-- {name ="combat", interval = 2000, chance = 10, type = COMBAT_ENERGYDAMAGE, minDamage = -210, maxDamage = -300, range = 1, shootEffect = CONST_ANI_ENERGY, target = false},
		-- {name ="speed", interval = 2000, chance = 15, speedChange = -700, radius = 1, effect = CONST_ME_MAGIC_RED, target = true, duration = 30000}
		{ "melee", damage = { 0, 500 } },
		{ element = "mana drain", damage = { 30, 120 }, chance = 10, range = 7 },
		{ element = "fire", damage = { 150, 250 }, chance = 20, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 1, missile = "fire", aim = "target" },
		{ element = "life drain", damage = { 300, 480 }, chance = 20, length = 8, effect = "purple energy" },
		{ element = "energy", damage = { 210, 300 }, chance = 10, range = 1, missile = "energy" },
		{ slows = { by = 0.7, lasts = 30 }, chance = 15, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 40, defense = 40, mitigation = 1.74,
	defenses = {
		{ heals = { 80, 250 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},

	summons = {
		most = 1,
		{ "fire elemental", chance = 10 },
	},
})
