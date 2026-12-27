monster("Ancient Spawn of Morgathla", {
	description = "Ancient Spawn Of Morgathla",
	health = 900000, experience = 70000, speed = 135,
	outfit = { look = 1055 },
	corpse = 21004,
	reward_boss = true,

	boss = { number = 1551, rank = "archfoe" },

	retarget = { every = 2, chance = 4 },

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

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 80 },
		{ element = "life drain", damage = { 135, 280 }, chance = 8, range = 7, radius = 5, effect = "hit area", missile = "whirling axe", aim = "target" },
		{ element = "physical", damage = { 90, 200 }, chance = 8, range = 7, effect = "explosion", missile = "whirling axe" },
	},

	armor = 190, defense = 190,
})
