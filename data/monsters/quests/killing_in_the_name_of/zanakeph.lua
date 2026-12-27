monster("Zanakeph", {
	description = "Zanakeph",
	health = 13000, experience = 9900, speed = 165,
	outfit = { look = 231 },
	race = "undead",
	corpse = 6305,
	reward_boss = true,

	retarget = { every = 2, chance = 6 },
	flees_below = 700,
	avoids = { "energy" },

	shouts = { "I SENSE LIFE", "FEEEED MY ETERNAL HUNGER!" },

	loot = {
		{ 6299 }, -- death ring
		{ 7430 }, -- dragonbone staff
		{ 3031, count = 100 }, -- gold coin
		{ 2903 }, -- golden mug
		{ 3035, count = 10 }, -- platinum coin
		{ 10316, count = 3 }, -- unholy bone
		{ 9058, chance = 78 }, -- gold ingot
		{ 6499, chance = 56 }, -- demonic essence
		{ 3370, chance = 47.27 }, -- knight armor
		{ 3385, chance = 40 }, -- crown helmet
		{ 7642, chance = 37, count = 3 }, -- great spirit potion
		{ 5925, chance = 37, count = 5 }, -- hardened bone
		{ 10451, chance = 37 }, -- jade hat
		{ 239, chance = 35, count = 4 }, -- great health potion
		{ 8896, chance = 35 }, -- slightly rusted armor
		{ 3032, chance = 33, count = 5 }, -- small emerald
		{ 3029, chance = 33, count = 5 }, -- small sapphire
		{ 238, chance = 25, count = 3 }, -- great mana potion
		{ 3360, chance = 13.5 }, -- golden armor
		{ 12304, chance = 6.78 }, -- maxilla maximus
		{ 5741, chance = 5 }, -- skull helmet
		{ 8057, chance = 3.39 }, -- divine plate
		{ 3392, chance = 1.69 }, -- royal helmet
	},

	resists = { physical = 20, energy = -10, earth = 100, fire = 100, ice = 50, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 480 } },
		{ element = "physical", damage = { 300, 400 }, chance = 5, range = 7, radius = 4, effect = "hit area", aim = "target" },
		{ element = "death", damage = { 125, 600 }, chance = 10, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "earth", damage = { 100, 390 }, chance = 5, range = 7, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "earth", damage = { 0, 180 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ element = "earth", damage = { 150, 690 }, chance = 10, length = 8, spread = 3, effect = "poison area" },
		{ element = "life drain", damage = { 300, 700 }, chance = 10, length = 8, spread = 3, effect = "red magic" },
		{ element = "life drain", damage = { 100, 200 }, chance = 10, radius = 3, effect = "red magic" },
		{ "undead dragon curse", chance = 10 },
	},

	armor = 40, defense = 40, mitigation = 1.94,
	defenses = {
		{ heals = { 200, 250 }, chance = 15, effect = "blue magic" },
	},
})
