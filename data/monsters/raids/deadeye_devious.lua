monster("Deadeye Devious", {
	description = "Deadeye Devious",
	health = 1450, experience = 750, speed = 150,
	outfit = { look = 151, head = 115, body = 76, legs = 33, feet = 117, addons = 2 },
	corpse = 18097,
	reward_boss = true,

	retarget = false,
	distance = 3, flees_below = 150, steady = 50,
	avoids = { "fire", "energy", "poison" },

	says = { "Let's kill 'em", "Arrrgh!", "You'll never take me alive!", "§%§&§! #*$§$!!", "You won't get me alive!" },

	loot = {
		{ 6102 }, -- deadeye devious' eye patch
		{ 3031, count = 140 }, -- gold coin
		{ 3114, chance = 85, count = 2 }, -- skull
		{ 3357, chance = 78 }, -- plate armor
		{ 3577, chance = 42, count = 3 }, -- meat
		{ 3370, chance = 28 }, -- knight armor
		{ 3267, chance = 21 }, -- dagger
		{ 3028, chance = 14 }, -- small diamond
		{ "great health potion", chance = 10 }, -- ASSUMED(15.40): the chance
		{ 3275, chance = 7 }, -- double axe
		{ 5926, chance = 7 }, -- pirate backpack
		{ "very old piece of paper", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "physical", damage = { 0, 350 }, every = 4, chance = 60, missile = "throwing knife" },
	},

	armor = 35, defense = 50, mitigation = 1.91,
	defenses = {
		{ heals = { 50, 150 }, every = 4, chance = 25, effect = "blue magic" },
	},
})
