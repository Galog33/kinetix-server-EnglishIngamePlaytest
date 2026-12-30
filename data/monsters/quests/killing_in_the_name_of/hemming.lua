monster("Hemming", {
	description = "Hemming",
	health = 3000, experience = 2850, speed = 105,
	outfit = { look = 308 },
	corpse = 18289,
	reward_boss = true,

	flees_below = 300, steady = 80,
	avoids = { "fire", "energy", "poison" },

	shouts = { "GRRR", "GRROARR" },

	loot = {
		{ 3031, count = 99 }, -- gold coin
		{ 10317 }, -- werewolf fur
		{ 5897 }, -- wolf paw
		{ 7643, chance = 98 }, -- ultimate health potion
		{ 3725, chance = 94, count = 5 }, -- brown mushroom
		{ 3035, chance = 94, count = 10 }, -- platinum coin
		{ 7439, chance = 82 }, -- berserk potion
		{ 3081, chance = 70 }, -- stone skin amulet
		{ 3027, chance = 62, count = 5 }, -- black pearl
		{ 5479, chance = 31 }, -- cat's paw
		{ 3741, chance = 21 }, -- troll green
		{ 10389, chance = 15 }, -- sai
		{ 7419, chance = 9.8 }, -- dreaded cleaver
		{ 3053, chance = 6 }, -- time ring
		{ 7428, chance = 2 }, -- bonebreaker
		{ "platinum amulet", chance = 0.85 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 30, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "life drain", damage = { 180, 265 }, chance = 10, radius = 3, effect = "red sound" },
		{ becomes = { monster = "Werewolf", lasts = 2 }, chance = 5, effect = "blue sound" },
		{ element = "physical", damage = 0, chance = 40, radius = 3, effect = "white sound" },
		{ "werewolf skill reducer", chance = 15, range = 1 },
	},

	armor = 40, defense = 40, mitigation = 1.64,
	defenses = {
		{ heals = { 50, 200 }, chance = 15, effect = "green magic" },
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, range = 7, effect = "purple sound" },
	},

	summons = {
		most = 2,
		{ "War Wolf" },
	},
})
