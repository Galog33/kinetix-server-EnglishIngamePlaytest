monster("The Rootkraken", {
	description = "The Rootkraken",
	health = 360000, experience = 600000, speed = 180,
	outfit = { look = 1765 },
	race = "venom",
	corpse = 49124,
	reward_boss = true, pushes_items = false, pushes_creatures = false, shy = true,

	boss = { number = 2528, rank = "archfoe" },

	retarget = { every = 4, chance = 25 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3043, count = 3 }, -- crystal coin
		{ 3035, count = 100 }, -- platinum coin
		{ 32626, chance = 44.444 }, -- amber
		{ 7643, chance = 42.593, count = 20 }, -- ultimate health potion
		{ 7642, chance = 42.593, count = 14 }, -- great spirit potion
		{ 238, chance = 31.481, count = 14 }, -- great mana potion
		{ 23375, chance = 31.481, count = 8 }, -- supreme health potion
		{ 23374, chance = 25.926, count = 15 }, -- ultimate spirit potion
		{ 237, chance = 25.926, count = 20 }, -- strong mana potion
		{ 3037, chance = 24.074, count = 2 }, -- yellow gem
		{ 32769, chance = 20.37, count = 2 }, -- white gem
		{ 47368, chance = 20 }, -- amber slayer
		{ 47369, chance = 20 }, -- amber greataxe
		{ 47370, chance = 20 }, -- amber bludgeon
		{ 47374, chance = 20 }, -- amber sabre
		{ 47375, chance = 20 }, -- amber axe
		{ 47376, chance = 20 }, -- amber cudgel
		{ 47377, chance = 20 }, -- amber crossbow
		{ 50239, chance = 20 }, -- amber kusarigama
		{ 32624, chance = 18.519 }, -- amber with a bug
		{ 32625, chance = 18.519 }, -- amber with a dragonfly
		{ 3041, chance = 18.519, count = 2 }, -- blue gem
		{ 32623, chance = 7.407 }, -- giant topa
		{ 50152, chance = 6.78 }, -- collar of orange plasma
		{ 48516, chance = 5.556 }, -- root tentacle
		{ 32622, chance = 5.556 }, -- giant amethyst
		{ 30061, chance = 3.704 }, -- giant sapphire
		{ 48517, chance = 1.852 }, -- fish eye
		{ 30060, chance = 1.852 }, -- giant emerald
		{ 48514, chance = 1.852 }, -- strange inedible fruit
		{ "amber crusher", chance = 1.69 },
	},

	resists = { energy = 15, earth = -10, fire = -15 },
	immune = { "paralysis", "invisibility", "drunkenness" },

	attacks = {
		{ "melee", damage = { 800, 1200 } },
		{ element = "death", damage = { 450, 700 }, chance = 40, range = 6, missile = "death" },
	},

	armor = 85, defense = 85, mitigation = 3.19,
})
