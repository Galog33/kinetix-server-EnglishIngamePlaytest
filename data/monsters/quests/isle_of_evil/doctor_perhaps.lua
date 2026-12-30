monster("Doctor Perhaps", {
	description = "Doctor Perhaps",
	health = 475, experience = 325, speed = 100,
	outfit = { look = 133, head = 95, legs = 93, feet = 114, addons = 1 },
	corpse = 18158,
	reward_boss = true,

	boss = { number = 564, rank = "bane" },

	avoids = { "fire", "energy", "poison" },

	says = {
		"I might use some parts of you in my next creation!",
		"You're only a testsubject to me!",
		"My creations will kill you!",
		"You can't beat what you can't comprehend!",
	},

	loot = {
		{ 3031, chance = 2, count = 95 }, -- gold coin
		{ 3035, chance = 30, count = 9 }, -- platinum coin
		{ 9399, chance = 1 }, -- mighty helm of green sparks
		{ 9372, chance = 1 }, -- meat shield
		{ 9373, chance = 1 }, -- glutton's mace
		{ 9383, chance = 1 }, -- trousers of the ancients
	},

	resists = { physical = -5, energy = 20, earth = 20, fire = 10, drown = 100, ice = 20, holy = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 43 } },
		{ element = "drown", damage = { 17, 55 }, chance = 15, range = 5, radius = 3, effect = "energy loss", missile = "small earth", aim = "target" },
		-- poison
		{ over_time = { condition = "poison", total = { 20, 40 }, every = 2 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 15, defense = 15, mitigation = 0.48,
	defenses = {
		{ heals = { 10, 30 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Zombie", chance = 10 },
	},
})
