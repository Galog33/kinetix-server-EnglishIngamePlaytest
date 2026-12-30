monster("Big Boss Trolliver", {
	description = "Big Boss Trolliver",
	health = 150, experience = 105, speed = 95,
	outfit = { look = 281 },
	corpse = 861,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 432, rank = "nemesis" },

	retarget = { every = 2, chance = 5 },
	steady = 95,

	says = { "Me big nauti! Hehehe!", "Frind or day?!" },

	loot = {
		{ "gold coin", count = 64 },
		{ "spear" },
		{ "meat", chance = 25 },
		{ "wooden shield", chance = 12 }, -- ASSUMED(15.40): the chance
		{ "hand axe", chance = 9.65 },
		{ "leather boots", chance = 9 },
		{ "silver amulet", chance = 5.45 },
		{ "studded club", chance = 5.45 },
		{ "bunch of troll hair", chance = 1.8 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 45 } },
	},

	armor = 25, defense = 25,

	summons = {
		most = 5,
		{ "Troll Champion", chance = 30 },
	},
})
