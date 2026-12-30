monster("Terofar", {
	description = "Terofar",
	health = 40000, experience = 24000, speed = 220,
	outfit = { look = 12, head = 19, legs = 77, feet = 79 },
	corpse = 6068,
	reward_boss = true,

	retarget = { every = 2, chance = 25 },

	says = { "Terofar cast a greater death curse on you!" },
	shouts = {
		"IT TOOK AN ARMY OF YOUR KIND TO DEFEAT THE WARDEN. NOW YOU ARE ALONE!",
		"THE WARDS ARE FAILING! MY ESCAPE IS ONLY A MATTER OF TIME!!",
		"FEELS GOOD TO BE BACK IN ACTION!",
	},

	loot = {
		{ 20062 }, -- cluster of solace
		{ 20264 }, -- unrealized dream
		{ 20063 }, -- dream matter
		{ 6499 }, -- demonic essence
		{ 5954 }, -- demon horn
		{ 3031, count = 200 }, -- gold coin
		{ 3035, count = 50 }, -- platinum coin
		{ 16121, chance = 44.44, count = 8 }, -- green crystal shard
		{ 281, chance = 38.89 }, -- giant shimmering pearl (green)
		{ 282, chance = 38.89 }, -- giant shimmering pearl (brown)
		{ 238, chance = 33.33, count = 10 }, -- great mana potion
		{ 16120, chance = 33.33, count = 8 }, -- violet crystal shard
		{ 16119, chance = 22.22, count = 8 }, -- blue crystal shard
		{ 3415, chance = 22.22 }, -- guardian shield
		{ 9058, chance = 16.67 }, -- gold ingot
		{ 3038, chance = 16.67 }, -- green gem
		{ 3420, chance = 11.11 }, -- demon shield
		{ 3419, chance = 11.11 }, -- crown shield
		{ 8051, chance = 11.11 }, -- voltage armor
		{ 3041, chance = 11.11 }, -- blue gem
		{ "small amethyst", chance = 8.8, count = 9 }, -- ASSUMED(15.40): the chance
		{ "small topaz", chance = 8, count = 12 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 8, count = 17 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.1, count = 20 }, -- ASSUMED(15.40): the chance
		{ "small emerald", chance = 7, count = 25 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 6.9, count = 4 }, -- ASSUMED(15.40): the chance
		{ 8049, chance = 6.11 }, -- lavos armor
		{ 8063, chance = 5.56 }, -- paladin armor
		{ 7643, chance = 3.89, count = 10 }, -- ultimate health potion
		{ 20276, chance = 3.56 }, -- dream warden mask
		{ 813, chance = 2.91 }, -- terra boots
		{ 7642, chance = 2.78, count = 5 }, -- great spirit potion
		{ 3079, chance = 1.91 }, -- boots of haste
		{ 5741, chance = 1.91 }, -- skull helmet
		{ 3414, chance = 0.96 }, -- mastermind shield
		{ 3554, chance = 0.91 }, -- steel boots
		{ 3392, chance = 0.91 }, -- royal helmet
		{ 3366, chance = 0.61 }, -- magic plate armor
		{ 8054, chance = 0.41 }, -- earthborn titan armor
	},

	resists = { energy = 50, earth = 50, fire = 50, ice = 50, holy = 50, death = 50 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", skill = 180, attack = 100 },
		{ element = "death", damage = { 700, 1500 }, chance = 30, length = 8, effect = "small clouds" },
		{ element = "physical", damage = { 0, 750 }, chance = 18, range = 7, radius = 1, missile = "whirling axe", aim = "target" },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 300, 500 }, chance = 30, radius = 8, effect = "blue magic" },
		{ hastens = { by = 0.784, lasts = 7 }, chance = 18, effect = "green magic" },
	},
})
