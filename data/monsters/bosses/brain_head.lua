monster("Brain Head", {
	description = "Brain Head",
	health = 75000, experience = 0, speed = 0,
	outfit = { item = 32418 },
	race = "undead",
	corpse = 32272,
	reward_boss = true, shy = true,

	boss = { number = 1862, rank = "archfoe" },

	prefers = {},

	says = {
		"Feel the power of death unleashed!",
		"I will rule again and my realm of death will span the world!",
		"My lich-knights will conquer this world for me!",
	},

	loot = {
		{ "crystal coin", chance = 96.3, count = 3 },
		{ "diamond", chance = 55.56, count = 2 },
		{ "ultimate mana potion", chance = 51.85, count = 6 },
		{ "white gem", chance = 51.85, count = 2 },
		{ "supreme health potion", chance = 29.63 },
		{ "mastermind potion", chance = 22.22 },
		{ "cursed bone", chance = 22.22 },
		{ "berserk potion", chance = 18.52 },
		{ "death toll", chance = 18.52, count = 2 },
		{ "ivory comb", chance = 18.52 },
		{ "bullseye potion", chance = 14.81, count = 10 },
		{ "ultimate spirit potion", chance = 14.81, count = 6 },
		{ "moonstone", chance = 14.81 },
		{ "spooky hood", chance = 8.52 },
		{ "silver hand mirror", chance = 7.41 },
		{ "amber with a dragonfly", chance = 7.41 },
		{ "angel figurine", chance = 5.05 },
		{ "green gem", chance = 5, count = { 2, 2 } }, -- ASSUMED(15.40): the chance
		{ "giant topaz", chance = 3.7 },
		{ "phantasmal axe", chance = 3.7 },
		{ "ghost claw", chance = 3.7 },
		{ "giant amethyst", chance = 3.7 },
		{ 32621, chance = 3.2 }, -- ring of souls
		{ "brain head's right hemisphere", chance = 2.47 },
	},

	resists = { ice = -30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "death", damage = { 700, 1200 }, chance = 80, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "life drain", damage = { 900, 1300 }, chance = 20, length = 8, effect = "electric spark" },
	},

	armor = 78, defense = 78, mitigation = 5.21,
})
