monster("The Fire Empowered Duke", {
	description = "The Fire Empowered Duke",
	health = 350000, experience = 40000, speed = 135,
	outfit = { look = 1047 },
	corpse = 27641,

	retarget = { every = 2, chance = 50 },

	says = { "Chhhhhhh!", "SzzzzSzzz! SzzzzSzzz!" },

	loot = {
		{ 3031, count = 198 }, -- gold coin
		{ 3035, chance = 67.61, count = 3 }, -- platinum coin
		{ 9058, chance = 0.39 }, -- gold ingot
		{ 5911, chance = 3.23 }, -- red piece of cloth
		{ 5878, chance = 14.71 }, -- minotaur leather
		{ 11472, chance = 6.58, count = 2 }, -- minotaur horn
		{ 21201, chance = 13.16 }, -- execowtioner mask
		{ 239, chance = 11.48 }, -- great health potion
		{ 238, chance = 10.06 }, -- great mana potion
		{ 3577, chance = 7.23 }, -- meat
		{ 9057, chance = 5.81, count = 2 }, -- small topaz
		{ 3030, chance = 4.52, count = 2 }, -- small ruby
		{ 7412, chance = 0.9 }, -- butcher's axe
		{ 3381, chance = 0.77 }, -- crown armor
		{ 21176, chance = 1.42 }, -- execowtioner axe
		{ 3318, chance = 0.77 }, -- knight axe
		{ 7413, chance = 0.39 }, -- titan axe
		{ 7401, chance = 0.52 }, -- minotaur trophy
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	absorbs = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1300 } },
		{ element = "fire", damage = { 0, 1500 }, chance = 15, range = 3, length = 6, spread = 8, effect = "fire area" },
		{ element = "fire", damage = { 0, 1500 }, chance = 20, range = 3, length = 9, spread = 4, effect = "burning" },
		{ element = "physical", damage = { 135, 1500 }, chance = 15, radius = 2, effect = "explosion" },
		{ element = "physical", damage = { 0, 1500 }, chance = 15, radius = 8, effect = "hit area" },
	},

	armor = 40, defense = 40,
})
