monster("Necropharus", {
	description = "Necropharus",
	health = 750, experience = 1050, speed = 180,
	outfit = { look = 209 },
	corpse = 18293,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	distance = 4,

	says = { "You will rise as my servant!", "Praise to my master Urgith!" },

	loot = {
		{ 10320 }, -- book of necromantic rituals
		{ 3031, count = 99 }, -- gold coin
		{ 11475 }, -- necromantic robe
		{ 5809 }, -- soul stone
		{ 3311, chance = 52 }, -- clerical mace
		{ 3324, chance = 47 }, -- skull staff
		{ 3337, chance = 38 }, -- bone club
		{ 3114, chance = 19 }, -- skull
		{ 3732, chance = 14 }, -- green mushroom
		{ 3070, chance = 14 }, -- moonlight rod
		{ 3116, chance = 9.5 }, -- big bone
		{ 3441, chance = 9.5 }, -- bone shield
		{ "short sword", chance = 8.9 }, -- ASSUMED(15.40): the chance
		{ "scale armor", chance = 5.5 }, -- ASSUMED(15.40): the chance
		{ "snakebite rod", chance = 5 }, -- ASSUMED(15.40): the chance
		{ 3079, chance = 4.7 }, -- boots of haste
		{ 3574, chance = 4.7 }, -- mystic turban
		{ 237, chance = 4.7 }, -- strong mana potion
		{ "grave flower", chance = 1.5 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 }, over_time = { condition = "poison", total = 8, every = 4 } },
		{ element = "physical", damage = { 60, 217 }, every = 3, chance = 70, range = 5, effect = "death area", missile = "sudden death" },
		{ element = "life drain", damage = { 80, 120 }, every = 1, chance = 20, range = 1 },
		{ element = "fire", damage = { 50, 140 }, every = 1, chance = 17, range = 7, effect = "burning", missile = "fire" },
		{ element = "energy", damage = { 50, 140 }, every = 1, chance = 17, range = 7, effect = "energy hit", missile = "energy" },
	},

	armor = 25, defense = 25, mitigation = 1.88,
	defenses = {
		{ heals = { 0, 300 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 6,
		{ "Ghoul", every = 1, chance = 20, most = 2 },
		{ "Ghost", every = 1, chance = 17, most = 2 },
		{ "Mummy", every = 1, chance = 15, most = 2 },
	},
})
