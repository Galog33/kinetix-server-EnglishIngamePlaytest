monster("Paiz the Pauperizer", {
	description = "Paiz the Pauperizer",
	health = 8500, experience = 6300, speed = 140,
	outfit = { look = 362 },
	corpse = 11653,
	light = { level = 3, color = 161 },
	reward_boss = true,

	retarget = { every = 5, chance = 10 },
	avoids = { "energy", "poison" },

	says = { "You will die zhouzandz deazhz!", "For ze emperor!" },

	loot = {
		{ 11660 }, -- broken draken mail
		{ 11661 }, -- broken slicer
		{ 11658 }, -- draken sulphur
		{ 11659 }, -- draken wristbands
		{ 3031, count = 99 }, -- gold coin
		{ 5881 }, -- lizard scale
		{ 3577, count = 5 }, -- meat
		{ 3035, count = 10 }, -- platinum coin
		{ 5904, chance = 43 }, -- magic sulphur
		{ 239, chance = 36.96, count = 3 }, -- great health potion
		{ 3037, chance = 36.96 }, -- yellow gem
		{ 7642, chance = 32.61, count = 3 }, -- great spirit potion
		{ 238, chance = 30.43, count = 3 }, -- great mana potion
		{ 3039, chance = 23.91 }, -- red gem
		{ 10389, chance = 23.91 }, -- sai
		{ 3038, chance = 21.74 }, -- green gem
		{ 10390, chance = 19.57 }, -- zaoan sword
		{ 10384, chance = 15.22 }, -- zaoan armor
		{ 3386, chance = 13.04 }, -- dragon scale mail
		{ 8052, chance = 10.87 }, -- swamplair armor
		{ 11657, chance = 10.87 }, -- twiceslicer
		{ 3041, chance = 8.7 }, -- blue gem
		{ 11651, chance = 8.7 }, -- elite draken mail
		{ 3032, chance = 8.7, count = 8 }, -- small emerald
		{ 12307, chance = 4.35 }, -- harness
		{ "blade of corruption", chance = 3.8 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = 40, fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "fire", damage = { 240, 550 }, chance = 10, length = 5, spread = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 200, 350 }, chance = 12, range = 7, effect = "fire area", missile = "fire" },
		{ element = "earth", damage = { 280, 450 }, chance = 12, range = 4, radius = 4, effect = "poff", missile = "earth", aim = "target" },
		{ "soulfire rune", chance = 10 },
		-- poison
		{ over_time = { condition = "poison", total = 20, every = 2 }, chance = 11, range = 7, missile = "poison" },
	},

	armor = 35, defense = 35, mitigation = 3.19,
	defenses = {
		{ heals = { 230, 330 }, chance = 25, effect = "blue magic" },
	},
})
