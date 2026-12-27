monster("Katex Blood Tongue", {
	description = "Katex Blood Tongue",
	health = 6300, experience = 5000, speed = 100,
	outfit = { look = 1300, head = 76, body = 57, legs = 113, feet = 113 },
	corpse = 34189,
	reward_boss = true,

	boss = { number = 1981, rank = "archfoe" },

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "energy" },

	loot = {
		{ 3035, count = 17 }, -- platinum coin
		{ 7643, count = 5 }, -- ultimate health potion
		{ 9058, chance = 25 }, -- gold ingot
		{ 33943, chance = 21.11 }, -- werehyaena nose
		{ 3036, chance = 5 }, -- violet gem
		{ 34100, chance = 4.44 }, -- katex' blood
		{ 33944, chance = 4.44 }, -- werehyaena talisman
		{ 34219, chance = 3.89 }, -- werehyaena trophy
		{ 5741, chance = 3.33 }, -- skull helmet
		{ 3041, chance = 3.33 }, -- blue gem
		{ 3420, chance = 1.67 }, -- demon shield
		{ 3281, chance = 1.67 }, -- giant sword
		{ 14247, chance = 1.67 }, -- ornate crossbow
		{ 3063, chance = 1.67 }, -- gold ring
		{ 3366, chance = 1.11 }, -- magic plate armor
		{ 7404, chance = 1.11 }, -- assassin dagger
		{ 7440, chance = 1.11 }, -- mastermind potion
		{ 22083, chance = 1.11 }, -- moonlight crystals
		{ 23531, chance = 1.11 }, -- ring of green plasma
		{ 7422, chance = 1.11 }, -- jade hammer
		{ 3342, chance = 1 }, -- war axe
		{ 21168, chance = 1 }, -- alloy legs
		{ 34258, chance = 0.56 }, -- red silk flower
		{ 7382, chance = 0.56 }, -- demonrage sword
		{ 3360, chance = 0.56 }, -- golden armor
		{ 33778, chance = 0.36 }, -- raw watermelon tourmaline
		{ 282, chance = 0.14 }, -- giant shimmering pearl (brown)
	},

	resists = { earth = 40, fire = 10 },
	immune = { "paralysis", "outfit", "invisibility", "bleeding" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 350, 500 }, chance = 30, range = 5, length = 3, spread = 3, effect = "poff", missile = "large rock" },
		{ element = "death", damage = { 300, 400 }, chance = 40, radius = 5, effect = "death area" },
		{ "katex deatht", damage = { 250, 350 }, chance = 30 },
	},

	armor = 38,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "werehyaena", every = 5, chance = 50 },
	},
})
