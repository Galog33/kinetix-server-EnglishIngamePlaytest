monster("Melting Frozen Horror", {
	health = 70000, experience = 65000, speed = 120,
	outfit = { look = 261 },
	race = "undead",
	corpse = 7282,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1336, rank = "archfoe" },

	retarget = { every = 2, chance = 5 },

	says = { "Chrrrrrk! Chrrrk!" },

	loot = {
		{ "platinum coin", count = 30 },
		{ 3031, count = 100 }, -- gold coin
		{ 3031, count = 11 }, -- gold coin
		{ 22721 }, -- gold token
		{ 22516 }, -- silver token
		{ "spark sphere" },
		{ "blue crystal shard", chance = 65.2 },
		{ "great mana potion", chance = 62 },
		{ "great spirit potion", chance = 58.7, count = 5 },
		{ "crystalline arrow", chance = 45.7, count = 100 },
		{ "yellow gem", chance = 21.7 },
		{ "small amethyst", chance = 19.6, count = 10 },
		{ 7643, chance = 19.5, count = 3 }, -- ultimate health potion
		{ "small ruby", chance = 17.4 },
		{ 3039, chance = 16.3 }, -- red gem
		{ 281, chance = 16.3 }, -- giant shimmering pearl
		{ "green gem", chance = 16.3 },
		{ "small topaz", chance = 15.2 },
		{ "crusader helmet", chance = 15.2 },
		{ 9661, chance = 14.111 }, -- frosty heart
		{ "small emerald", chance = 14.1, count = 10 },
		{ "hailstorm rod", chance = 13 },
		{ "assassin star", chance = 12.6 },
		{ "shard", chance = 11.5 },
		{ 16120, chance = 9.66, count = 5 }, -- violet crystal shard
		{ 16121, chance = 9.66, count = 5 }, -- green crystal shard
		{ 7459, chance = 9.66 }, -- pair of earmuffs
		{ 23516, chance = 9.66 }, -- instable proto matter
		{ 3333, chance = 9.66 }, -- crystal mace
		{ 16160, chance = 9.66 }, -- crystalline sword
		{ 7441, chance = 5.1 }, -- ice cube
		{ 3041, chance = 5 }, -- blue gem
		{ "glowing carrot", chance = 3.42 },
		{ "violet gem", chance = 3.3 },
		{ "huge chunk of crude iron", chance = 2.74 },
		{ "relic sword", chance = 2.17 },
		{ "hammer of wrath", chance = 2.17 },
		{ "coal eyes", chance = 2.05 },
		{ "crystalline armor", chance = 2.05 },
		{ 3028, chance = 0.73 }, -- small diamond
		{ 7449, chance = 0.58 }, -- crystal sword
		{ 8059, chance = 0.5 }, -- frozen plate
		{ 24958, chance = 0.5, unique = true }, -- part of a rune
		{ 3284, chance = 0.32 }, -- ice rapier
		{ 16175, chance = 0.2 }, -- shiny blade
		{ 14247, chance = 0.2 }, -- ornate crossbow
		{ 19363, chance = 0.2 }, -- runic ice shield
		{ "broken key ring", chance = 0.11 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 1, energy = -5, fire = -15, death = -1, ice = 100 },
	absorbs = { ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 70, 300 } },
		{ "hirintror freeze", chance = 15 },
		{ element = "ice", damage = { 750, 1050 }, chance = 15, range = 7, radius = 3, effect = "blocked hit", missile = "ice", aim = "target" },
		{ "ice golem paralyze", chance = 11 },
		{ "hirintror skill reducer", chance = 10 },
	},

	armor = 60, defense = 60,
	defenses = {
		{ heals = 0, chance = 20, radius = 7, effect = "blocked hit" },
	},
})
