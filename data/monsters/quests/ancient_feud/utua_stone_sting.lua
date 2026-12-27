monster("Utua Stone Sting", {
	description = "Utua Stone Sting",
	health = 6400, experience = 5100, speed = 110,
	outfit = { look = 398 },
	race = "undead",
	corpse = 12512,
	reward_boss = true,

	boss = { number = 1984, rank = "archfoe" },

	prefers = { nearest = 60, random = 40 },

	loot = {
		{ 3035, count = 17 }, -- platinum coin
		{ 7643, count = 5 }, -- ultimate health potion
		{ 9651, chance = 54.05, count = 5 }, -- scorpion tail
		{ 3010, chance = 10.81 }, -- emerald bangle
		{ 24391, chance = 8.65 }, -- coral brooch
		{ 822, chance = 7.57 }, -- lightning legs
		{ 34101, chance = 4.32 }, -- utua's poison
		{ 24392, chance = 3.24 }, -- gemmed figurine
		{ 5741, chance = 3.24 }, -- skull helmet
		{ 3036, chance = 3.24 }, -- violet gem
		{ 7427, chance = 2.7 }, -- chaos mace
		{ 9058, chance = 2.7 }, -- gold ingot
		{ 3038, chance = 2.7 }, -- green gem
		{ 3333, chance = 2.16 }, -- crystal mace
		{ 821, chance = 2.16 }, -- magma legs
		{ 7386, chance = 2.16 }, -- mercenary sword
		{ 14040, chance = 2.16 }, -- warrior's axe
		{ 823, chance = 1.62 }, -- glacier kilt
		{ 7456, chance = 1.62 }, -- noble axe
		{ 7440, chance = 1.08 }, -- mastermind potion
		{ 23531, chance = 1.08 }, -- ring of green plasma
		{ 12546, chance = 0.54 }, -- fist on a stick
		{ 14043, chance = 0.54 }, -- guardian axe
		{ 3366, chance = 0.54 }, -- magic plate armor
		{ 34258, chance = 0.54 }, -- red silk flower
		{ 10438, chance = 0.54 }, -- spellweaver's robe
		{ 3420, chance = 0.36 }, -- demon shield
		{ 824, chance = 0.36 }, -- glacier robe
		{ 33778, chance = 0.36 }, -- raw watermelon tourmaline
	},

	resists = { energy = 15, earth = 40, fire = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, over_time = { condition = "poison", total = 1000, every = 4 } },
		{ element = "earth", damage = { 200, 300 }, chance = 30, effect = "poison area", missile = "poison" },
		{ element = "earth", damage = { 300, 450 }, chance = 25, length = 3, spread = 3, effect = "poison area", missile = "poison arrow" },
		{ element = "life drain", damage = { 0, 400 }, every = 4, chance = 40, length = 4, spread = 3, effect = "blood" },
	},

	armor = 42,
	defenses = {
		{ heals = { 60, 100 }, chance = 10, effect = "blue magic" },
	},
})
