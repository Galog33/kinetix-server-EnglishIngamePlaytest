monster("Xogixath", {
	description = "xogixath",
	health = 28000, experience = 22000, speed = 95,
	outfit = { look = 842, head = 3, body = 16, legs = 75, feet = 79, addons = 2 },
	race = "fire",
	corpse = 12838,
	reward_boss = true,

	boss = { number = 1827, rank = "bane" },


	loot = {
		{ "platinum coin", count = 9 },
		{ 3039, chance = 65, count = 2 }, -- red gem
		{ "stone skin amulet", chance = 54 },
		{ "small sapphire", chance = 48, count = 3 },
		{ "fire axe", chance = 34 },
		{ "green crystal shard", chance = 16 },
		{ "blue crystal splinter", chance = 7.5 }, -- ASSUMED(15.40): the chance
		{ "small enchanted sapphire", chance = 7 }, -- ASSUMED(15.40): the chance
		{ 31369, chance = 6.5 }, -- gryphon mask
		{ "green crystal fragment", chance = 4.8 }, -- ASSUMED(15.40): the chance
		{ "golden mask", chance = 4.08 },
		{ "sea horse figurine", chance = 2.4 },
		{ "wand of inferno", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "wand of draconia", chance = 2.1 }, -- ASSUMED(15.40): the chance
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ 31557, chance = 0.52 }, -- blister ring
		{ 30403, chance = 0.25 }, -- enchanted theurgic amulet. ASSUMED(15.40): the chance
		{ "winged boots", chance = 0.12 },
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
