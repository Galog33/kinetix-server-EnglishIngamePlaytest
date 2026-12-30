monster("Ghulosh", {
	description = "Ghulosh",
	health = 300000, experience = 45000, speed = 50,
	outfit = { look = 1062, head = 78, body = 113, legs = 94, feet = 18, addons = 3 },
	corpse = 26133,
	reward_boss = true,

	boss = { number = 1608, rank = "archfoe" },

	retarget = { every = 2, chance = 4 },
	prefers = { nearest = 100 },
	steady = 98,

	loot = {
		{ "platinum coin", chance = 90, count = 53 },
		{ "crystal coin", chance = 90, count = 12 },
		{ "great spirit potion", chance = 90, count = 8 },
		{ "supreme health potion", chance = 90, count = 8 },
		{ "ultimate mana potion", chance = 90, count = 10 },
		{ "ultimate spirit potion", chance = 90, count = 8 },
		{ "silver token", chance = 90, count = 6 },
		{ "bullseye potion", chance = 90 },
		{ "demon horn", chance = 90 },
		{ "magic sulphur", chance = 90 },
		{ 3039, chance = 90 }, -- red gem
		{ "stone skin amulet", chance = 90 },
		{ "yellow gem", chance = 90 },
		{ "wand of voodoo", chance = 90 },
		{ "slightly rusted helmet", chance = 35.29 },
		{ "berserk potion", chance = 34.4 },
		{ "mastermind potion", chance = 30, count = 2 },
		{ 49271, chance = 30, count = 2 }, -- transcendence potion
		{ "onyx chip", chance = 30, count = 12 },
		{ "small diamond", chance = 30, count = 12 },
		{ "small emerald", chance = 30, count = 12 },
		{ "small ruby", chance = 30, count = 12 },
		{ "small topaz", chance = 30, count = 12 },
		{ "blue gem", chance = 30 },
		{ "solid rage", chance = 30 },
		{ "green gem", chance = 20.6 },
		{ "demonic essence", chance = 18.8 },
		{ "small amethyst", chance = 8.8 }, -- ASSUMED(15.40): the chance
		{ "slightly rusted shield", chance = 5.88 },
		{ 281, chance = 5.3 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
		{ "spellbook of lost souls", chance = 5.1 }, -- ASSUMED(15.40): the chance
		{ "violet gem", chance = 3.9 }, -- ASSUMED(15.40): the chance
		{ "ominous book", chance = 3.2 }, -- ASSUMED(15.40): the chance
		{ "gold token", chance = 1 },
		{ "butcher's axe", chance = 1 },
		{ "dreaded cleaver", chance = 1 },
		{ "mercenary sword", chance = 1 },
		{ "epaulette", chance = 0.5 },
		{ "giant emerald", chance = 0.5 },
		{ "unliving demonbone", chance = 0.5 },
	},

	resists = { energy = 5, earth = -5, ice = 20, holy = -5, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 150, attack = 280, every = 1 },
		{ element = "death", damage = { 900, 1500 }, chance = 12, length = 8, effect = "death area" },
		{ element = "death", damage = { 210, 600 }, chance = 12, length = 8, effect = "death area" },
		{ element = "death", damage = { 210, 600 }, chance = 12, range = 7, radius = 3, effect = "death area" },
		{ element = "life drain", damage = { 1500, 2000 }, chance = 12, range = 7, radius = 3, effect = "blood" },
	},

	armor = 40, defense = 40,
})
