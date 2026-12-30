monster("Weakened Shlorg", {
	description = "Weakened Shlorg",
	health = 10000, experience = 6500, speed = 135,
	outfit = { look = 565 },
	race = "venom",
	corpse = 18982,
	reward_boss = true, pushes_creatures = false,

	retarget = false,
	avoids = { "fire", "energy", "poison" },

	says = { "Tchhh!", "Slurp!" },

	loot = {
		{ 3031, count = 105 }, -- gold coin
		{ 3035, count = 8 }, -- platinum coin
		{ 9667 }, -- boggy dreads
		{ 8044, chance = 20 }, -- belted cape
		{ 3297, chance = 20 }, -- serpent sword
		{ 8084, chance = 20 }, -- springsprout rod
		{ 3037, chance = 10 }, -- yellow gem
		{ 3038, chance = 10 }, -- green gem
		{ 7643, chance = 10, count = 3 }, -- ultimate health potion
		{ 7642, chance = 10, count = 3 }, -- great spirit potion
		{ 238, chance = 10, count = 3 }, -- great mana potion
		{ 3032, chance = 10, count = 5 }, -- small emerald
		{ 9057, chance = 10, count = 5 }, -- small topaz
		{ 5910, chance = 10 }, -- green piece of cloth
		{ 5911, chance = 10 }, -- red piece of cloth
		{ 5914, chance = 10 }, -- yellow piece of cloth
		{ 8063, chance = 10 }, -- paladin armor
		{ "chaos mace", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "blue piece of cloth", chance = 3.7 }, -- ASSUMED(15.40): the chance
		{ 19083, chance = 3 }, -- silver raid token
		{ 19371, chance = 3 }, -- glass of goo
		{ 19372, chance = 3 }, -- goo shell
		{ "glorious axe", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "angelic axe", chance = 1.5 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 5, earth = 40, fire = 80, ice = -10, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 150, attack = 50, over_time = { condition = "poison", total = 180, every = 4 } },
		{ element = "life drain", damage = { 90, 180 }, chance = 10, length = 4, effect = "green magic" },
		{ element = "physical", damage = { 0, 150 }, chance = 14, radius = 5, effect = "green rings" },
		-- poison
		{ over_time = { condition = "poison", total = { 360, 440 }, every = 2 }, chance = 13, radius = 5, effect = "green rings" },
		{ "shlorg paralyze", chance = 11 },
	},

	armor = 10, defense = 15,
	defenses = {
		{ heals = { 95, 150 }, chance = 35, effect = "red magic" },
	},
})
