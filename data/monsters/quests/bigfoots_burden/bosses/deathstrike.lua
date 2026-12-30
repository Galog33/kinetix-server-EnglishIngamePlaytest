monster("Deathstrike", {
	description = "Deathstrike",
	health = 200000, experience = 400000, speed = 235,
	outfit = { look = 500 },
	corpse = 16088,
	reward_boss = true,

	boss = { number = 892, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	flees_below = 2000, steady = 50,

	says = {
		"Deeestructiooon!",
		"Maaahhhrrr!",
		"I am carnage incarnate!",
		"I've seen the light! And it was all engulfing fire!",
		"Taaake... this!",
	},

	loot = {
		{ 16136 }, -- deathstrike's snippet
		{ 16163, chance = 12.38 }, -- crystal crossbow
		{ 16164, chance = 11.43 }, -- mycological bow
		{ 16160, chance = 10.48 }, -- crystalline sword
		{ 16175, chance = 8.43 }, -- shiny blade
		{ 16161, chance = 7.43 }, -- crystalline axe
		{ 16162, chance = 6.57 }, -- mycological mace
		{ "decorative ribbon", chance = 3 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 25, energy = 40, earth = 100, fire = 50, ["life drain"] = 10, ice = 40, holy = 20, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 120, every = 1.3 },
		{ slows = { by = 0.4, lasts = 2.5 }, chance = 20, range = 7, missile = "whirling axe" },
		{ element = "fire", damage = { 820, 950 }, range = 7, effect = "fire area" },
		{ element = "energy", damage = { 350, 800 }, every = 1, chance = 12, range = 3, effect = "purple energy" },
	},

	armor = 25, defense = 35,
	defenses = {
		{ heals = { 1000, 5500 }, every = 1, chance = 25, effect = "blue magic" },
	},
})
