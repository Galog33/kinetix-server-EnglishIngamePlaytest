monster("Inky", {
	description = "Inky",
	health = 750, experience = 700, speed = 120,
	outfit = { look = 46 },
	corpse = 6065,
	light = { level = 2, color = 35 },
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	avoids = { "energy", "poison" },
	events = { "QuaraLeadersDeath" },

	says = { "Tssss!", "Gaaahhh!", "Gluh! Gluh!", "Boohaa!" },

	loot = {
		{ 3031, chance = 12, count = 13 }, -- gold coin
	},

	resists = { energy = -5, earth = 90, fire = 100, drown = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 156 }, over_time = { condition = "poison", total = 2, every = 4 } },
		{ element = "life drain", damage = { 0, 87 }, chance = 15, radius = 3, effect = "hit area" },
		{ element = "ice", damage = { 0, 80 }, chance = 19, radius = 3, effect = "ice area", missile = "poison" },
		{ element = "ice", damage = { 56, 87 }, chance = 7, radius = 4, effect = "ice area" },
		{ "quara constrictor electrify", chance = 10, range = 1 },
	},

	armor = 15, defense = 15, mitigation = 0.94,
})
