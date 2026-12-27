monster("Dawn Scorpion", {
	health = 65, experience = 45, speed = 72,
	outfit = { look = 43 },
	race = "venom",
	corpse = 5988,
	mana = 310, summonable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = { every = 2, chance = 10 },
	prefers = { nearest = 100 },
	flees_below = 5,

	loot = {
		{ 3031, count = 4 }, -- gold coin
	},

	resists = { energy = 5, earth = 100, fire = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 20, attack = 20, over_time = { condition = "poison", total = 40, every = 4 } },
		{ element = "earth", damage = { 10, 20 }, chance = 10, range = 1, effect = "poison area", missile = "poison" },
	},

	armor = 11, defense = 5,
})
