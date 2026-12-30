monster("Evil Mastermind", {
	description = "Evil Mastermind",
	health = 1295, experience = 675, speed = 175,
	outfit = { look = 256 },
	race = "undead",
	corpse = 7256,
	light = { level = 3, color = 180 },
	reward_boss = true,

	boss = { number = 569, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	distance = 3,
	avoids = { "fire", "energy" },

	says = {
		"You won't stop my masterplan to flood the world market with fake Bonelord language dictionaries!",
		"My calculations tell me you'll die!",
		"You can't stop me!",
		"Beware! My evil monolog is coming!",
	},

	loot = {
		{ 9391, chance = 10 }, -- fan club membership card
		{ 3031, count = 95 }, -- gold coin
		{ 3035, chance = 93, count = 3 }, -- platinum coin
	},

	resists = { physical = 5, energy = 90, earth = 100, ice = 20, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 77 }, every = 1.2 },
		{ element = "physical", damage = { 50, 78 }, chance = 30, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "fire", damage = { 66, 72 }, chance = 30, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "energy", damage = { 36, 57 }, chance = 30, range = 7, effect = "energy area", missile = "energy" },
		{ element = "life drain", damage = { 70, 73 }, chance = 30, range = 7, effect = "red magic" },
		{ element = "mana drain", damage = { 59, 75 }, chance = 30, range = 7, effect = "red magic" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 30, defense = 30, mitigation = 0.64,
	defenses = {
		{ heals = { 50, 110 }, chance = 30, effect = "energy hit" },
	},

	summons = {
		most = 3,
		{ "vampire", chance = 40 },
	},
})
