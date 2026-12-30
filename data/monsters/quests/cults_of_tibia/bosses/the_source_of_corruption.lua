monster("The Source of Corruption", {
	description = "The Source Of Corruption",
	health = 500000, experience = 0, speed = 60,
	outfit = { look = 979 },
	race = "undead",
	corpse = 23567,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1500, rank = "archfoe" },

	retarget = { every = 5, chance = 20 },
	steady = 95,

	reflects = { physical = 15, energy = 15, earth = 15, fire = 15, ["life drain"] = 15, ["mana drain"] = 15, drown = 15, ice = 15, holy = 15, death = 15 },
	loot = {
		{ "ancient stone" },
		{ "onyx chip" },
		{ "silver token", count = 3 },
		{ "gold token", count = 4 },
		{ "magic sulphur", count = 4 },
		{ "piece of hell steel", count = 5 },
		{ "platinum coin", count = 30 },
		{ "gold coin", count = 200 },
		{ "solid rage", chance = 65.6, count = 11 },
		{ "crystallized anger", chance = 61.6, count = 10 },
		{ "great mana potion", chance = 61.6, count = 5 },
		{ "great spirit potion", chance = 57.6, count = 8 },
		{ "ultimate health potion", chance = 52.8, count = 5 },
		{ "yellow gem", chance = 30.4 },
		{ "gold ingot", chance = 25.6 },
		{ 3039, chance = 24.8 }, -- red gem
		{ "small topaz", chance = 24.8, count = 20 },
		{ "small sapphire", chance = 20.8, count = 20 },
		{ "green gem", chance = 20 },
		{ "small amethyst", chance = 20, count = 33 },
		{ "opal", chance = 19.2, count = 2 },
		{ "small ruby", chance = 17.6, count = 20 },
		{ "blue gem", chance = 16.8 },
		{ "small emerald", chance = 16.8, count = 23 },
		{ 281, chance = 16 }, -- giant shimmering pearl
		{ 5906, chance = 15.2 }, -- demon dust
		{ "white piece of cloth", chance = 15.2, count = 4 },
		{ "gemmed figurine", chance = 14.4 },
		{ "skull staff", chance = 14.4 },
		{ 23533, chance = 12.8 }, -- ring of red plasma
		{ "sapphire hammer", chance = 12 },
		{ "enchanted chicken wing", chance = 12 },
		{ "great health potion", chance = 10, count = 3 }, -- ASSUMED(15.40): the chance
		{ "violet gem", chance = 8 },
		{ "strong health potion", chance = 6.8, count = 2 }, -- ASSUMED(15.40): the chance
		{ "silkweaver bow", chance = 5.3 },
		{ "violet crystal shard", chance = 4.52, count = 7 },
		{ "devil helmet", chance = 2.65 },
		{ "crude umbral slayer", chance = 1.99 },
		{ "umbral slayer", chance = 1.6 },
		{ "yalahari figurine", chance = 1.32 },
		{ "blood of the mountain", chance = 1.3 }, -- ASSUMED(15.40): the chance
		{ "heart of the mountain", chance = 1.1 }, -- ASSUMED(15.40): the chance
		{ "nightmare blade", chance = 0.94 }, -- ASSUMED(15.40): the chance
		{ "demonwing axe", chance = 0.8 },
		{ "heavy mace", chance = 0.8 },
		{ "rift bow", chance = 0.5 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1500 } },
		{ "source of corruption wave", chance = 15 },
	},

	armor = 30, defense = 30,
})
