monster("The Blightfather", {
	description = "The Blightfather",
	health = 400, experience = 400, speed = 145,
	outfit = { look = 348 },
	race = "venom",
	corpse = 10458,
	reward_boss = true,

	boss = { number = 638, rank = "nemesis" },

	retarget = { every = 5, chance = 12 },
	flees_below = 80,
	avoids = { "fire", "energy" },

	loot = {
		{ 3031, chance = 2, count = 61 }, -- gold coin
		{ 3031, chance = 2, count = 60 }, -- gold coin
		{ 9692, chance = 17.5 }, -- lump of dirt
		{ 9640, chance = 12.5 }, -- poisonous slime
		{ 10455, chance = 7 }, -- lancer beetle shell
		{ 10457, chance = 0.4 }, -- beetle necklace
		{ 3033, chance = 0.8 }, -- small amethyst
	},

	resists = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 40, attack = 80 },
	},

	armor = 25, defense = 25,
	defenses = {
		{ invisible = 10, every = 1, chance = 10, effect = "red magic" },
	},
})
