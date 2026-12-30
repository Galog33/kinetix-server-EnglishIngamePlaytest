monster("The Imperor", {
	description = "The Imperor",
	health = 15000, experience = 8000, speed = 155,
	outfit = { look = 237 },
	corpse = 6363,
	reward_boss = true,

	boss = { number = 304, rank = "nemesis" },

	retarget = { every = 5, chance = 5 },
	distance = 4, flees_below = 1500,

	says = { "Poke! Poke! <chuckle>", "Let me tickle you with my trident!", "I am so bad today" },

	loot = {
		{ 6499 }, -- demonic essence
		{ 3031, count = 150 }, -- gold coin
		{ 6534 }, -- imperor's trident
		{ 5944 }, -- soul orb
		{ 3451, chance = 53.85 }, -- pitchfork
		{ 3035, chance = 46.15, count = 3 }, -- platinum coin
		{ 3382, chance = 30.77 }, -- crown legs
		{ 3033, chance = 30.77, count = 4 }, -- small amethyst
		{ 3415, chance = 15.4 }, -- guardian shield
		{ 3019, chance = 15.38 }, -- demonbone amulet
		{ 826, chance = 15.38 }, -- magma coat
		{ 3320, chance = 11 }, -- fire axe
		{ "small sapphire", chance = 8, count = 4 }, -- ASSUMED(15.40): the chance
		{ 3364, chance = 7.69 }, -- golden legs
		{ 3442, chance = 7.69 }, -- tempest shield
		{ 3030, chance = 7.69, count = 4 }, -- small ruby
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
	},

	resists = { fire = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 100, over_time = { condition = "poison", total = 280, every = 4 } },
		{ element = "fire", damage = { 100, 350 }, chance = 20, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 100, 460 }, every = 2.5, chance = 12, range = 7, radius = 2, effect = "fire attack", missile = "fire", aim = "target" },
		{ "diabolic imp skill reducer", chance = 10, range = 7 },
	},

	armor = 15, defense = 15,
	defenses = {
		{ heals = { 275, 840 }, chance = 35, effect = "red magic" },
		{ "the imperor summon", chance = 21 },
		{ hastens = { by = 1.496, lasts = 5 }, chance = 12, effect = "red magic" },
		{ invisible = 10, chance = 11, effect = "teleport" },
	},
})
