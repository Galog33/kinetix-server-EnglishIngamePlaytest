monster("Execowtioner", {
	health = 3500, experience = 2400, speed = 135,
	outfit = { look = 609 },
	corpse = 21004,

	bestiary = {
		number = 1046, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Oramond Mountain Hideout, Oramond Minotaur Camp (northern camp), Underground Glooth Factory, Oramond Dungeon.",
	},

	retarget = { every = 2, chance = 4 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"I'm the one who puts the cute into execute!",
		"I'm here to punish!",
		"Justice is swift and unavoidable!",
		"I'll bring justice!",
		"There is excellence in execution!",
		"Your sentence is death!",
	},

	loot = {
		{ 3031, count = 198 }, -- gold coin
		{ 3035, chance = 67.61, count = 3 }, -- platinum coin
		{ 5878, chance = 14.71 }, -- minotaur leather
		{ 21201, chance = 13.16 }, -- execowtioner mask
		{ 239, chance = 11.48 }, -- great health potion
		{ 238, chance = 10.06 }, -- great mana potion
		{ 3577, chance = 7.23 }, -- meat
		{ 9057, chance = 5.81, count = 2 }, -- small topaz
		{ 11472, chance = 4.94, count = 2 }, -- minotaur horn
		{ 3030, chance = 4.52, count = 2 }, -- small ruby
		{ 5911, chance = 3.23 }, -- red piece of cloth
		{ 21176, chance = 1.42 }, -- execowtioner axe
		{ 3381, chance = 0.77 }, -- crown armor
		{ 3318, chance = 0.77 }, -- knight axe
		{ 7401, chance = 0.52 }, -- minotaur trophy
		{ 7412, chance = 0.476 }, -- butcher's axe
		{ 9058, chance = 0.39 }, -- gold ingot
		{ 7413, chance = 0.39 }, -- titan axe
	},

	resists = { physical = 10, energy = 10, earth = 15, ice = 10, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 80 },
		{ element = "life drain", damage = { 135, 280 }, chance = 8, range = 7, radius = 5, effect = "blood", missile = "whirling axe", aim = "target" },
		{ element = "physical", damage = { 90, 200 }, chance = 8, range = 7, effect = "explosion", missile = "whirling axe" },
	},

	armor = 41, defense = 40, mitigation = 2.54,
})
