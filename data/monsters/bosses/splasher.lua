monster("Splasher", {
	description = "Splasher",
	health = 1700, experience = 1500, speed = 260,
	outfit = { look = 47 },
	corpse = 6066,
	light = { level = 2, color = 35 },
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	avoids = { "energy", "poison" },

	says = { "Qua hah tsh!", "Teech tsha tshul!", "Quara tsha Fach!", "Tssssha Quara!", "Blubber.", "Blup." },

	loot = {
		{ "gold coin", chance = 75 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -25, earth = -15, fire = 100, drown = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 109 }, over_time = { condition = "poison", total = 5, every = 4 } },
		{ element = "life drain", damage = { 106, 169 }, chance = 8, range = 7, effect = "red magic" },
		{ element = "life drain", damage = { 162, 228 }, chance = 7, length = 8, effect = "poison hit" },
		{ element = "ice", damage = { 134, 148 }, chance = 9, length = 8, effect = "bubbles" },
		{ element = "ice", damage = { 101, 149 }, chance = 12, radius = 3, effect = "bubbles" },
		{ slows = { by = 0.3, lasts = 3 }, chance = 20, range = 1, effect = "red magic" },
	},

	armor = 15, defense = 15,
	defenses = {
		{ heals = { 100, 120 }, chance = 10, effect = "blue magic" },
	},
})
