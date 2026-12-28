monster("Lovely Yielothax", {
	name = "Lonely Yielothax",
	health = 1500, experience = 1250, speed = 150,
	outfit = { look = 408 },
	race = "venom",
	corpse = 12595,

	retarget = { every = 5, chance = 8 },

	shouts = { "IIEEH!! Iiih iih ih iiih!!!", "Iiiieeeh iiiieh iiieeh!", "Bsssmm bssmm bsssmmm" },

	loot = {
		{ 7440, chance = 0.49 }, -- mastermind potion
		{ 12742, chance = 0.3 }, -- yielowax
		{ 12805, chance = 0.32 }, -- yielocks
		{ 3031, chance = 99.8, count = 227 }, -- gold coin
		{ 3725, chance = 9.93, count = 3 }, -- brown mushroom
		{ 236, chance = 19.91 }, -- strong health potion
		{ 237, chance = 19.92 }, -- strong mana potion
		{ 3028, chance = 4.86, count = 5 }, -- small diamond
		{ 3034, chance = 0.95 }, -- talon
		{ 3048, chance = 4.02 }, -- might ring
		{ 12737, chance = 0.27 }, -- broken ring of ending
		{ 3073, chance = 0.51 }, -- wand of cosmic energy
		{ 3326, chance = 0.52 }, -- epee
		{ 9304, chance = 0.57 }, -- shockwave amulet
		{ 816, chance = 0.83 }, -- lightning pendant
		{ 822, chance = 0.48 }, -- lightning legs
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 50 },
		{ element = "life drain", damage = { 70, 130 }, chance = 18, length = 4, effect = "energy area" },
		{ element = "mana drain", damage = { 50, 150 }, chance = 10, length = 5, effect = "red magic" },
		{ element = "earth", damage = { 75, 120 }, chance = 10, radius = 3, effect = "poison hit", missile = "earth", aim = "target" },
		{ element = "earth", damage = { 120, 215 }, chance = 10, radius = 3, effect = "poison hit" },
		-- poison
		{ over_time = { condition = "poison", total = 50, every = 2 }, chance = 13, range = 7, effect = "poison hit", missile = "poison" },
	},

	armor = 30, defense = 45,
	defenses = {
		{ heals = { 100, 150 }, chance = 15, effect = "blue magic" },
	},
})
