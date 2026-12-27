monster("Srezz Yellow Eyes", {
	description = "Srezz Yellow Eyes",
	health = 6200, experience = 4800, speed = 117,
	outfit = { look = 220 },
	race = "venom",
	corpse = 6061,
	reward_boss = true,

	boss = { number = 1983, rank = "archfoe" },

	prefers = { nearest = 70, weakest = 30 },
	steady = 80,

	loot = {
		{ 3035, count = 17 }, -- platinum coin
		{ 7643, count = 5 }, -- ultimate health potion
		{ 9694, chance = 25.56, count = 3 }, -- snake skin
		{ 7440, chance = 17.78 }, -- mastermind potion
		{ 9058, chance = 16.11 }, -- gold ingot
		{ 16119, chance = 10.56 }, -- blue crystal shard
		{ 282, chance = 10.56 }, -- giant shimmering pearl (brown)
		{ 3027, chance = 10 }, -- black pearl
		{ 3036, chance = 8.33 }, -- violet gem
		{ 3038, chance = 7.22 }, -- green gem
		{ 3041, chance = 6.67 }, -- blue gem
		{ 24392, chance = 5.56 }, -- gemmed figurine
		{ 10313, chance = 5 }, -- winged tail
		{ 823, chance = 4.44 }, -- glacier kilt
		{ 34103, chance = 3.89 }, -- srezz' eye
		{ 5741, chance = 3.33 }, -- skull helmet
		{ 824, chance = 2.78 }, -- glacier robe
		{ 3342, chance = 2.22 }, -- war axe
		{ 23531, chance = 1.67 }, -- ring of green plasma
		{ 3281, chance = 1.11 }, -- giant sword
		{ 7382, chance = 0.56 }, -- demonrage sword
		{ 3040, chance = 0.56 }, -- gold nugget
		{ 34258, chance = 0.36 }, -- red silk flower
		{ 33778, chance = 0.36 }, -- raw watermelon tourmaline
	},

	resists = { energy = 10, earth = 40, fire = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "earth", damage = { 400, 500 }, chance = 20, range = 5, radius = 3, effect = "yellow rings", missile = "poison", aim = "target" },
		{ "lleech wavet", damage = { 200, 300 }, chance = 30 },
		{ element = "life drain", damage = { 200, 300 }, chance = 30, length = 5, spread = 3, effect = "blood" },
		{ element = "life drain", damage = { 200, 350 }, chance = 70, radius = 4, effect = "blood" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 250, 500 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.34, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
