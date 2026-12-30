monster("Guard Captain Quaid", {
	description = "Guard Captain Quaid",
	health = 55000, experience = 28000, speed = 92,
	outfit = { look = 1217, head = 38, body = 20, legs = 21, feet = 2, addons = 2 },
	corpse = 31654,
	reward_boss = true,

	boss = { number = 1791, rank = "bane" },

	distance = 4,

	loot = {
		{ "small sapphire" },
		{ "platinum coin", count = 20 },
		{ "leaf star", chance = 73, count = 2 },
		{ "throwing star", chance = 65, count = 6 },
		{ "hunting spear", chance = 62 },
		{ "gold ingot", chance = 48 },
		{ "blue gem", chance = 31 },
		{ "yellow gem", chance = 31 },
		{ 281, chance = 28 }, -- giant shimmering pearl (green)
		{ "cobra crest", chance = 11 },
		{ "green crystal shard", chance = 8.6 },
		{ "skull helmet", chance = 7.5 },
		{ 23542, chance = 7.2 }, -- collar of blue plasma
		{ 23529, chance = 0.2 }, -- ring of blue plasma. ASSUMED(15.40): the chance
		{ "crystal crossbow", chance = 0.2 }, -- ASSUMED(15.40): the chance
		{ "wood cape", chance = 0.2 }, -- ASSUMED(15.40): the chance
		{ "magma monocle", chance = 0.2 }, -- ASSUMED(15.40): the chance
		{ "sacred tree amulet", chance = 0.2 }, -- ASSUMED(15.40): the chance
		{ "small topaz", chance = 0.2 }, -- ASSUMED(15.40): the chance
		{ "blue crystal shard", chance = 0.2 }, -- ASSUMED(15.40): the chance
		{ "bow", chance = 0.2 }, -- ASSUMED(15.40): the chance
		{ "crossbow", chance = 0.2 }, -- ASSUMED(15.40): the chance
		{ "terra hood", chance = 0.2 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 0.2 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 0.2 }, -- red gem. ASSUMED(15.40): the chance
		{ "cobra hood", chance = 0.12 },
		{ "cobra boots", chance = 0.115 },
		{ "cobra crossbow", chance = 0.05 },
	},

	resists = { physical = 15, earth = 40, holy = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 580 } },
		{ element = "earth", damage = { 500, 620 }, chance = 18, radius = 4, effect = "green rings", missile = "earth", aim = "target" },
		{ element = "physical", damage = { 450, 700 }, chance = 22, missile = "throwing knife" },
		{ element = "physical", damage = { 350, 550 }, chance = 14, length = 5, effect = "explosion hit" },
		{ element = "fire", damage = { 400, 550 }, chance = 15, radius = 1, effect = "fire area", missile = "burst arrow", aim = "target" },
		{ element = "earth", damage = { 300, 480 }, chance = 12, length = 5, effect = "explosion hit" },
		{ element = "earth", damage = { 300, 450 }, chance = 10, radius = 3, effect = "green rings" },
	},

	armor = 86, defense = 86,
})
