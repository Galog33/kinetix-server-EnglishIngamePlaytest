monster("Reflection of Mawhawk", {
	description = "a reflection of Mawhawk",
	health = 45000, experience = 14000, speed = 135,
	outfit = { look = 595 },
	corpse = 21004,

	retarget = { every = 2, chance = 4 },

	loot = {
		{ 3031, count = 198 }, -- gold coin
		{ "unrealized dream", chance = 81, count = 2 }, -- ASSUMED(15.40): the chance
		{ 3035, chance = 67.61, count = 3 }, -- platinum coin
		{ "frazzle tongue", chance = 15 }, -- ASSUMED(15.40): the chance
		{ 5878, chance = 14.71 }, -- minotaur leather
		{ 21201, chance = 13.16 }, -- execowtioner mask
		{ "cluster of solace", chance = 12, count = 2 }, -- ASSUMED(15.40): the chance
		{ 239, chance = 11.48 }, -- great health potion
		{ 238, chance = 10.06 }, -- great mana potion
		{ "brown crystal splinter", chance = 8.5, count = 9 }, -- ASSUMED(15.40): the chance
		{ "blue crystal splinter", chance = 7.5, count = 9 }, -- ASSUMED(15.40): the chance
		{ 3577, chance = 7.23 }, -- meat
		{ "green crystal splinter", chance = 6.9, count = 9 }, -- ASSUMED(15.40): the chance
		{ 11472, chance = 6.58, count = 2 }, -- minotaur horn
		{ 9057, chance = 5.81, count = 2 }, -- small topaz
		{ 3030, chance = 4.52, count = 2 }, -- small ruby
		{ 5911, chance = 3.23 }, -- red piece of cloth
		{ 21176, chance = 1.42 }, -- execowtioner axe
		{ 7412, chance = 0.9 }, -- butcher's axe
		{ 3381, chance = 0.77 }, -- crown armor
		{ 3318, chance = 0.77 }, -- knight axe
		{ 7401, chance = 0.52 }, -- minotaur trophy
		{ 9058, chance = 0.39 }, -- gold ingot
		{ 7413, chance = 0.39 }, -- titan axe
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 } },
		{ "melee", skill = 90, attack = 80 },
		{ element = "life drain", damage = { 135, 280 }, chance = 8, range = 7, radius = 5, effect = "blood", missile = "whirling axe", aim = "target" },
		{ element = "physical", damage = { 90, 500 }, chance = 8, range = 7, effect = "explosion", missile = "whirling axe" },
		{ element = "earth", damage = { 300, 685 }, every = 1.8, chance = 10, length = 7, effect = "stones" },
	},

	armor = 55, defense = 55,
})
