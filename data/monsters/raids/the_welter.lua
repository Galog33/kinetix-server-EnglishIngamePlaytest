monster("The Welter", {
	description = "The Welter",
	health = 25000, experience = 11000, speed = 128,
	outfit = { look = 563 },
	corpse = 18974,
	reward_boss = true,

	boss = { number = 964, rank = "nemesis" },

	retarget = { every = 2, chance = 5 },
	flees_below = 300,

	shouts = { "FCHHHHH" },

	loot = {
		{ 3029, chance = 20, count = 2 }, -- small sapphire
		{ 236, chance = 20, count = 2 }, -- strong health potion
		{ 3081, chance = 20 }, -- stone skin amulet
		{ 237, chance = 20, count = 2 }, -- strong mana potion
		{ 3035, chance = 20, count = 10 }, -- platinum coin
		{ 3031, chance = 20, count = 100 }, -- gold coin
		{ 3370, chance = 3 }, -- knight armor
		{ 3369, chance = 2 }, -- warrior helmet
		{ 3436, chance = 2 }, -- medusa shield
		{ 3284, chance = 2 }, -- ice rapier
		{ 4839, chance = 2 }, -- hydra egg
		{ 3079, chance = 1 }, -- boots of haste
		{ 9302, chance = 1 }, -- sacred tree amulet
		{ 9058, chance = 0.8 }, -- gold ingot
		{ "spellbook of mind control", chance = 0.73 }, -- ASSUMED(15.40): the chance
		{ 281, chance = 0.6 }, -- giant shimmering pearl (green)
		{ 19357, chance = 0.5 }, -- shrunken head necklace
		{ 3392, chance = 0.5 }, -- royal helmet
		{ 19083, chance = 0.2 }, -- silver raid token
		{ 19356, chance = 0.2 }, -- triple bolt crossbow
	},

	resists = { ice = 50, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 100 },
		-- poison
		{ over_time = { condition = "poison", total = { 500, 660 }, every = 2 }, chance = 17, length = 8, spread = 3, effect = "small plants" },
		{ element = "death", damage = { 200, 450 }, chance = 14, length = 8, spread = 3, effect = "black smoke" },
		{ element = "ice", damage = { 150, 270 }, chance = 18, range = 7, radius = 4, effect = "ice attack", missile = "ice", aim = "target" },
		{ element = "ice", damage = { 120, 230 }, chance = 13, range = 1, radius = 1, effect = "ice attack", missile = "ice", aim = "target" },
		{ "the welter paralyze", chance = 9 },
	},

	armor = 27, defense = 45,
	defenses = {
		{ heals = { 250, 600 }, chance = 32, effect = "blue magic" },
		{ heals = { 150, 700 }, chance = 12, radius = 5, effect = "green magic" },
		{ "the welter summon2", chance = 9 },
		{ "the welter heal", chance = 8 },
	},

	summons = {
		most = 1,
		{ "spawn of the welter", chance = 16 },
	},
})
