monster("The Time Guardian", {
	description = "The Time Guardian",
	health = 290000, experience = 50000, speed = 170,
	outfit = { look = 945, addons = 1 },
	race = "undead",
	corpse = 25085,
	reward_boss = true,

	boss = { number = 1290, rank = "archfoe" },

	retarget = { every = 2, chance = 5 },

	says = { "This place is sacred!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 25 }, -- platinum coin
		{ 3033, count = 10 }, -- small amethyst
		{ 3028, count = 10 }, -- small diamond
		{ 3032, count = 10 }, -- small emerald
		{ 3030, count = 10 }, -- small ruby
		{ 9057, count = 10 }, -- small topaz
		{ 238, count = 5 }, -- great mana potion
		{ 7642, count = 10 }, -- great spirit potion
		{ 7643, count = 10 }, -- ultimate health potion
		{ 16119, count = 3 }, -- blue crystal shard
		{ 16121, count = 3 }, -- green crystal shard
		{ 16120, count = 3 }, -- violet crystal shard
		{ 7439 }, -- berserk potion
		{ 3041 }, -- blue gem
		{ 3038 }, -- green gem
		{ 22721 }, -- gold token
		{ 22516 }, -- silver token
		{ "cluster of solace", chance = 26.9 },
		{ "diamond sceptre", chance = 17.8 },
		{ 3039, chance = 17.3 }, -- red gem
		{ 281, chance = 15.6 }, -- giant shimmering pearl
		{ "huge chunk of crude iron", chance = 9.62 },
		{ "glacier kilt", chance = 8.89 },
		{ "glacier robe", chance = 6.67 },
		{ 12306, chance = 2 }, -- leather whip
		{ 11454, chance = 2 }, -- luminous orb
		{ 5904, chance = 2 }, -- magic sulphur
		{ 7440, chance = 2 }, -- mastermind potion
		{ 3098, chance = 2 }, -- ring of healing
		{ 3036, chance = 2 }, -- violet gem
		{ 3037, chance = 2 }, -- yellow gem
		{ 821, chance = 1 }, -- magma legs
		{ 10323, chance = 1 }, -- guardian boots
		{ 3324, chance = 1 }, -- skull staff
		{ 3081, chance = 1 }, -- stone skin amulet
		{ 10323, chance = 1 }, -- guardian boots
		{ 8076, chance = 1 }, -- spellscroll of prophecies
		{ 24956, chance = 0.5, unique = true }, -- part of a rune
		{ 5809, chance = 0.1, unique = true }, -- soul stone
		{ 3439, chance = 0.1 }, -- phoenix shield
		{ 7417, chance = 0.1 }, -- runed sword
	},

	resists = { energy = 80, earth = 80, fire = 80, ["life drain"] = 80, ["mana drain"] = 80, drown = 80, ice = 80, holy = 80, death = 80 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 190, attack = 300 },
		{ element = "death", damage = { 600, 780 }, chance = 15, range = 7, radius = 4, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 600, 780 }, chance = 15, length = 9, effect = "energy hit" },
		{ element = "energy", damage = { 600, 780 }, chance = 15, length = 9, effect = "energy area" },
		-- energy damage
		{ over_time = { condition = "energy", total = 2000, every = 2 }, chance = 20, radius = 7, effect = "blocked hit" },
		-- bleed
		{ over_time = { condition = "bleeding", total = 2000, every = 2 }, chance = 20, length = 9, effect = "blocked hit" },
	},

	armor = 70, defense = 70,
	defenses = {
		{ "time guardian", chance = 10 },
		{ "time guardiann", chance = 10 },
	},
})
