monster("Countess Sorrow", {
	description = "Countess Sorrow",
	health = 6500, experience = 13000, speed = 200,
	outfit = { look = 241, head = 20 },
	race = "undead",
	corpse = 6343,
	light = { level = 3, color = 203 },
	reward_boss = true,

	boss = { number = 306, rank = "nemesis" },

	retarget = false,
	flees_below = 540,

	says = {
		"I'm so sorry ... for youuu!",
		"You won't rest in peace! Never ever!",
		"Sleep ... for eternity!",
		"Dreams can come true. As my dream of killing you.",
		"You are lost pathetic mortal.",
	},

	loot = {
		{ 6536 }, -- countess sorrow's frozen tear
		{ 6499, chance = 20.59 }, -- demonic essence
		{ 3031, chance = 82.35, count = 169 }, -- gold coin
		{ 3035, chance = 55.88, count = 4 }, -- platinum coin
		{ 5944, chance = 85.29 }, -- soul orb
		{ 3567, chance = 32.35 }, -- blue robe
		{ 3312, chance = 4.21 }, -- silver mace
		{ 3557, chance = 8.82 }, -- plate legs
		{ 3084, chance = 23.53 }, -- protection amulet
		{ 3049, chance = 5.88 }, -- stealth ring
		{ 3123, chance = 47.06 }, -- worn leather boots
	},

	resists = { physical = 100, energy = 10, earth = 100, fire = -10, ["life drain"] = 100, ice = 50, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", skill = 156, attack = 100, over_time = { condition = "poison", total = 920, every = 4 } },
		{ element = "life drain", damage = { 420, 980 }, chance = 10, range = 7, radius = 1, effect = "poison hit", missile = "poison", aim = "target" },
		{ element = "mana drain", damage = { 45, 90 }, chance = 12, radius = 3, effect = "yellow rings" },
		{ "phantasm drown", chance = 20 },
		{ drunk = 10, chance = 15, range = 7, radius = 6, effect = "red magic" },
	},

	armor = 25, defense = 20,
	defenses = {
		{ heals = { 415, 625 }, chance = 26, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "poff" },
		{ hastens = { by = 0.736, lasts = 6 }, chance = 11, effect = "red magic" },
	},

	summons = {
		most = 3,
		{ "Phantasm", chance = 7 },
		{ "Phantasm Summon", chance = 7 },
	},
})
