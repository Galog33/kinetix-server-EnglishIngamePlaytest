monster("Lethal Lissy", {
	description = "Lethal Lissy",
	health = 1450, experience = 500, speed = 120,
	outfit = { look = 155, head = 77, legs = 76, feet = 115, addons = 3 },
	corpse = 18157,
	reward_boss = true, pushes_creatures = false,

	retarget = false,
	steady = 50,

	loot = {
		{ "small diamond", chance = 12.5 },
		{ "meat", chance = 18.75, count = 3 },
		{ "gold coin", chance = 50, count = 60 },
		{ "gold coin", chance = 50, count = 61 },
		{ 3114, chance = 81.25, count = 2 }, -- skull
		{ "pirate backpack", chance = 6.25 },
		{ "plate armor", chance = 56.25 },
		{ "knight armor", chance = 12.5 },
		{ "very old piece of paper", chance = 25 },
		{ 6100 }, -- lethal lissy's shirt
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
	},

	armor = 35, defense = 50, mitigation = 1.2,
	defenses = {
		{ heals = { 200, 250 }, every = 6, chance = 65, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Pirate Cutthroat", chance = 50 },
	},
})
