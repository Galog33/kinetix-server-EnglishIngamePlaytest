monster("Pinata Dragon", {
	health = 10000, experience = 50, speed = 0,
	outfit = { item = 25062 },
	race = "undead",
	corpse = 25063,
	reward_boss = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = {
		"You can't have my treasures!",
		"Hit me one more time!",
		"Na Nana Naaa Naaa!",
		"You'll never get my stuff!",
		"Do you really want to hurt me?",
		"Bring it on!",
	},

	-- From the statistics of the wiki. ASSUMED(15.40): the chance of the last four, which are listed without a number
	loot = {
		{ 6569, count = 5 }, -- candy
		{ 30316, chance = 54, count = 2 }, -- surprise bag
		{ 3598, chance = 51, count = 9 }, -- cookie
		{ 30202, chance = 13.8 }, -- winterberry liquor
		{ 30198, chance = 9.5 }, -- meringue cake
		{ 6574, chance = 8.4 }, -- bar of chocolate
		{ 30315, chance = 6.8 }, -- pinata
		{ 24949, chance = 5.3 }, -- costume bag (retro)
		{ 30197, chance = 4.8 }, -- festive backpack
		{ 6279, chance = 3.9 }, -- party cake
		{ 24402, chance = 3.6 }, -- chocolatey dragon scale legs
		{ 24397, chance = 2.2 }, -- Ferumbras' candy hat
		{ 2991, chance = 1.3 }, -- doll
		{ 123, chance = 0.48 }, -- toy mouse
		{ 5791, chance = 0.36 }, -- stuffed dragon
		{ 30317, chance = 0.12 }, -- Ferumbras puppet
		{ 6576, chance = 0.1 }, -- fireworks rocket
		{ 6570, chance = 0.1 }, -- surprise bag (blue)
		{ 6571, chance = 0.1 }, -- surprise bag (red)
		{ 2995, chance = 0.1 }, -- piggy bank
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 6, 40 }, chance = 60, range = 7, effect = "cake", missile = "cake" },
		{ becomes = { monster = "chicken", lasts = 6 }, chance = 8, range = 7, effect = "blue magic", aim = "target" },
	},

	armor = 1, defense = 1,
	defenses = {
		{ heals = { 130, 170 }, chance = 30, effect = "death area" },
	},
})
