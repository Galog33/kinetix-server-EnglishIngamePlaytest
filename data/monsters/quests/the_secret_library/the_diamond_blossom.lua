monster("The Diamond Blossom", {
	description = "The Diamond Blossom",
	health = 20000, experience = 10000, speed = 175,
	outfit = { look = 1068, head = 9, legs = 86, feet = 79, addons = 3 },
	race = "undead",
	corpse = 28802,
	reward_boss = true,

	boss = { number = 1598, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", chance = 82 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 75 }, -- ASSUMED(15.40): the chance
		{ "great spirit potion", chance = 21 }, -- ASSUMED(15.40): the chance
		{ "soul orb", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "demonic essence", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "golden lotus brooch", chance = 12 }, -- ASSUMED(15.40): the chance
		{ "flask of demonic blood", chance = 12 }, -- ASSUMED(15.40): the chance
		{ "peacock feather fan", chance = 11 }, -- ASSUMED(15.40): the chance
		{ "assassin star", chance = 9.1 }, -- ASSUMED(15.40): the chance
		{ "small amethyst", chance = 8.8 }, -- ASSUMED(15.40): the chance
		{ "moonlight rod", chance = 3.5 }, -- ASSUMED(15.40): the chance
		{ 3007, chance = 1.5 }, -- crystal ring. ASSUMED(15.40): the chance
	},

	resists = { death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
