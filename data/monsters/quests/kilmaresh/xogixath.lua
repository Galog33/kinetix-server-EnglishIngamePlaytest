monster("Xogixath", {
	description = "xogixath",
	health = 28000, experience = 22000, speed = 95,
	outfit = { look = 842, head = 3, body = 16, legs = 75, feet = 79, addons = 2 },
	race = "fire",
	corpse = 12838,
	reward_boss = true,

	boss = { number = 1827, rank = "bane" },

	events = { "XogixathDeath" },

	loot = {
		{ "platinum coin", count = 9 },
		{ 3039, chance = 65, count = 2 }, -- red gem
		{ "green crystal shard", chance = 16 },
		{ "sea horse figurine", chance = 2.4 },
		{ "winged boots", chance = 0.12 },
		{ "small sapphire", chance = 48, count = 3 },
		{ "stone skin amulet", chance = 54 },
		{ 31369, chance = 6.5 }, -- gryphon mask
		{ "fire axe", chance = 34 },
		{ 31557, chance = 0.52 }, -- blister ring
	},

	resists = { ice = -10, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 650 } },
		{ "sudden death rune", damage = { 450, 550 }, chance = 16, range = 5 },
		{ element = "fire", damage = { 400, 480 }, chance = 14, range = 5, radius = 3, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 400, 550 }, chance = 10, radius = 4, effect = "explosion hit" },
		{ element = "fire", damage = { 420, 600 }, chance = 12, length = 5, spread = 3, effect = "burning" },
	},

	armor = 86, defense = 86,
})
