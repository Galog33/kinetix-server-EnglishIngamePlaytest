monster("Mawhawk", {
	description = "Mawhawk",
	health = 45000, experience = 14000, speed = 135,
	outfit = { look = 595 },
	corpse = 20295,
	reward_boss = true, pushes_items = false,

	boss = { number = 1028, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },

	says = { "Better flee now!", "Watch my maws!" },

	loot = {
		{ 20062, chance = 30, count = 2 }, -- cluster of solace
		{ 20198, chance = 30 }, -- frazzle tongue
		{ 20264, chance = 30, count = 2, unique = true }, -- unrealized dream
		{ "brown crystal splinter", chance = 23.1, count = { 5, 5 } },
		{ "blue crystal shard", chance = 12 },
		{ 3031, chance = 10, count = 100 }, -- gold coin
		{ 3035, chance = 10, count = 25 }, -- platinum coin
		{ 3280, chance = 10 }, -- fire sword
		{ 5880, chance = 10 }, -- iron ore
		{ 5895, chance = 10 }, -- fish fin
		{ 5911, chance = 10 }, -- red piece of cloth
		{ 5925, chance = 10 }, -- hardened bone
		{ 7404, chance = 10 }, -- assassin dagger
		{ 7407, chance = 10 }, -- haunted blade
		{ 7418, chance = 10 }, -- nightmare blade
		{ 16120, chance = 10, count = 3 }, -- violet crystal shard
		{ 16121, chance = 10, count = 3 }, -- green crystal shard
		{ 16122, chance = 10, count = 5 }, -- green crystal splinter
		{ 16124, chance = 10, count = 5 }, -- blue crystal splinter
	},

	resists = { earth = 20, fire = 20, ice = 15, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 90 },
		{ element = "earth", damage = { 300, 685 }, every = 1.8, chance = 10, length = 7, effect = "stones" },
		{ element = "earth", damage = { 250, 590 }, chance = 9, radius = 6, effect = "big plants" },
	},

	armor = 55, defense = 55,
})
