monster("Sin Devourer", {
	health = 2700, experience = 500, speed = 180,
	outfit = { look = 320 },
	race = "undead",

	retarget = { every = 0.01, chance = 8 },
	distance = 4,

	loot = {
		{ 3740, chance = 4.83 }, -- shadow herb
		{ 3084, chance = 0.85 }, -- protection amulet
		{ 3055, chance = 0.12 }, -- platinum amulet
		{ 3079, chance = 0.12 }, -- boots of haste
		{ 237, chance = 1.6 }, -- strong mana potion
		{ 3031, chance = 89.84, count = 110 }, -- gold coin
		{ 7407, chance = 0.32 }, -- haunted blade
		{ 7427, chance = 0.12 }, -- chaos mace
		{ 9028, chance = 0.13 }, -- crystal of balance
		{ 3007, chance = 1.03 }, -- crystal ring
		{ 8042, chance = 0.52 }, -- spirit cloak
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 30, over_time = { condition = "poison", total = 80, every = 4 } },
		{ "nightstalker paralyze", chance = 19, range = 7 },
		{ element = "mana drain", damage = { 100, 200 }, chance = 50, range = 1, effect = "holy area" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 40, range = 6, effect = "ice area", missile = "snowball" },
		{ "silencer skill reducer", chance = 30, range = 4 },
	},

	armor = 30, defense = 35,
	defenses = {
		{ heals = { 60, 130 }, chance = 13, effect = "blue magic" },
		{ invisible = 10, chance = 10, effect = "yellow rings" },
	},
})
