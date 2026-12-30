monster("The Horned Fox", {
	description = "the Horned Fox",
	health = 265, experience = 300, speed = 105,
	outfit = { look = 202 },
	corpse = 5983,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 70, weakest = 10, most_harmful = 20 },
	avoids = { "fire", "energy", "poison" },

	says = { "You will never get me!", "I'll be back!", "Catch me, if you can!", "Help me, Boys!" },

	loot = {
		{ 5804 }, -- nose ring
		{ 3031, chance = 96, count = 99 }, -- gold coin
		{ 5878, chance = 96 }, -- minotaur leather
		{ 11472, chance = 92.59, count = 2 }, -- minotaur horn
		{ 11482, chance = 85 }, -- piece of warrior armor
		{ 7363, chance = 48, count = 14 }, -- piercing bolt
		{ 3359, chance = 25 }, -- brass armor
		{ 3577, chance = 18, count = 2 }, -- meat
		{ 3413, chance = 14 }, -- battle shield
		{ "hatchet", chance = 8.1 }, -- ASSUMED(15.40): the chance
		{ 3483, chance = 7.41 }, -- fishing rod
		{ 236, chance = 7.41 }, -- strong health potion
		{ "dwarven helmet", chance = 5 },
		{ 3275, chance = 3.7 }, -- double axe
		{ 3049, chance = 1.5 }, -- stealth ring. ASSUMED(15.40): the chance
		{ "wand of cosmic energy", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	resists = { ice = -1, death = -1 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "physical", damage = { 0, 20 }, every = 1, chance = 25, range = 7, missile = "bolt" },
		-- poison
		{ every = 1, chance = 17, range = 7, missile = "poison" }, -- it only shows; the file of Canary has a condition without damage
	},

	armor = 17, defense = 16,
	defenses = {
		{ heals = { 25, 75 }, every = 1, chance = 15, effect = "red magic" },
		{ invisible = 10, every = 1, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 6,
		{ "Minotaur Archer", every = 1, chance = 13, most = 2 },
		{ "Minotaur Guard", every = 1, chance = 13, most = 2 },
		{ "Minotaur Mage", every = 1, chance = 13, most = 2 },
	},
})
