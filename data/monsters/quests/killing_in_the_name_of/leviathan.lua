monster("Leviathan", {
	description = "Leviathan",
	health = 6000, experience = 5000, speed = 379,
	outfit = { look = 275 },
	corpse = 949,
	reward_boss = true,

	retarget = { every = 2, chance = 50 },
	flees_below = 600, steady = 95,

	shouts = { "CHHHRRRR", "HISSSS" },

	loot = {
		{ 9303 }, -- leviathan's amulet
		{ 9613 }, -- sea serpent trophy
		{ 8895, chance = 83 }, -- rusted armor
		{ 3035, chance = 82, count = 7 }, -- platinum coin
		{ 8898, chance = 77 }, -- rusted legs
		{ 7428, chance = 58 }, -- bonebreaker
		{ 3029, chance = 50, count = 5 }, -- small sapphire
		{ 237, chance = 50 }, -- strong mana potion
		{ 9604, chance = 14 }, -- moon backpack
		{ 8059, chance = 1.5 }, -- frozen plate
		{ "crystalline armor", chance = 0.79 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -15, energy = -10, fire = 30, drown = 100, ice = 100, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "earth", damage = { 130, 460 }, every = 1, chance = 8, length = 9, spread = 3, effect = "big plants" },
		{ element = "ice", damage = { 365, 491 }, every = 1, chance = 10, length = 9, spread = 3, effect = "ice area" },
		{ element = "drown", damage = { 15, 20 }, every = 1, chance = 11, radius = 4, effect = "energy loss", aim = "target" },
	},

	armor = 20, defense = 30, mitigation = 1.98,
	defenses = {
		{ heals = { 100, 500 }, chance = 25, effect = "blue magic" },
	},
})
