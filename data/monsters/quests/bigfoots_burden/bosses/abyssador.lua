monster("Abyssador", {
	description = "Abyssador",
	health = 340000, experience = 400000, speed = 230,
	outfit = { look = 495 },
	corpse = 16067,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 887, rank = "archfoe" },

	retarget = { every = 5, chance = 10 },
	events = { "BossesWarzoneDeath" },

	shouts = {
		"*** STEALTH ***",
		"*** TIME ***",
		"*** IMPORTANT ***",
		"*** BRAINS *** SMALL ***",
		"*** DEATH ***",
		"*** FIRE *** HOME *** VICTORY ***",
		"*** EXISTENCE *** FUTILE ***",
	},

	loot = {
		{ 16206 }, -- abyssador's lash
		{ 16163, chance = 8.333 }, -- crystal crossbow
		{ 16161, chance = 7.333 }, -- crystalline axe
		{ 16175, chance = 5.333 }, -- shiny blade
		{ 16160, chance = 6.666 }, -- crystalline sword
		{ 16164, chance = 6.263 }, -- mycological bow
		{ 16155, chance = 2.754 }, -- decorative ribbon
		{ 16162, chance = 2.754 }, -- mycological mace
	},

	resists = { energy = 15, earth = 100, fire = 15, ice = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 300, attack = 150, every = 3 },
		-- energy damage
		{ over_time = { condition = "energy", total = 800, every = 1 }, every = 1, chance = 10, radius = 4, effect = "small plants", missile = "poison" },
		{ element = "energy", damage = { 500, 1600 }, chance = 20, radius = 4, effect = "energy hit", missile = "energy" },
		{ "abyssador poison wave", damage = { 1000, 1800 }, every = 1, chance = 20 },
	},

	armor = 15, defense = 20,
	defenses = {
		{ heals = { 0, 300000 }, every = 1, chance = 1, effect = "blue magic" },
		{ heals = 1000, every = 5, chance = 30, effect = "blue magic" },
		{ invisible = 10, chance = 25, effect = "blue magic" },
	},
})
