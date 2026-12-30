monster("Custodian", {
	description = "Custodian",
	health = 47000, experience = 27500, speed = 105,
	outfit = { look = 1217, head = 1, body = 1, addons = 1 },
	corpse = 31923,
	reward_boss = true,

	boss = { number = 1770, rank = "bane" },


	loot = {
		{ "small sapphire" },
		{ "platinum coin", chance = 82 }, -- ASSUMED(15.40): the chance
		{ "throwing star", chance = 65, count = 6 },
		{ "hunting spear", chance = 62 },
		{ "gold ingot", chance = 48 },
		{ "blue gem", chance = 31 },
		{ "yellow gem", chance = 31 },
		{ 281, chance = 28 }, -- giant shimmering pearl (green)
		{ "cobra crest", chance = 11 },
		{ "green crystal shard", chance = 8.6 },
		{ "skull helmet", chance = 7.5 },
		{ "fire axe", chance = 3.1 }, -- ASSUMED(15.40): the chance
		{ 3093, chance = 0.26 }, -- club ring. ASSUMED(15.40): the chance
		{ "cobra club", chance = 0.1 },
	},

	resists = { physical = 70, earth = 100, fire = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ "explosion wave", damage = { 450, 600 }, chance = 14 },
		{ element = "physical", damage = { 400, 610 }, chance = 10, radius = 5, effect = "explosion hit" },
		{ element = "fire", damage = { 500, 730 }, chance = 12, radius = 4, effect = "fire attack" },
	},

	armor = 86, defense = 86,
})
