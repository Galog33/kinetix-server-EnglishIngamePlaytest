monster("Zugurosh", {
	description = "Zugurosh",
	health = 90500, experience = 10000, speed = 165,
	outfit = { look = 12, head = 3, body = 18, legs = 19, feet = 91 },
	race = "fire",
	corpse = 7893,

	boss = { number = 434, rank = "bane" },

	retarget = { every = 5, chance = 15 },
	flees_below = 4500, steady = 85,

	says = {
		"You will run out of resources soon enough!",
		"One little mistake and you're all are mine!",
		"I sense your strength fading!",
		"I know you will show a weakness!",
		"Your fear will make you prone to mistakes!",
	},

	loot = {
		{ 6499 }, -- demonic essence
		{ 3031, count = 194 }, -- gold coin
		{ 8899, chance = 54 }, -- slightly rusted legs
		{ 8896, chance = 45 }, -- slightly rusted armor
		{ 238, chance = 27 }, -- great mana potion
		{ 7642, chance = 26 }, -- great spirit potion
		{ 239, chance = 23, count = 2 }, -- great health potion
		{ 7643, chance = 22 }, -- ultimate health potion
		{ 9058, chance = 21 }, -- gold ingot
		{ 3035, chance = 21, count = 30 }, -- platinum coin
		{ 6104, chance = 21 }, -- jewel case
		{ 5944, chance = 21, count = 10 }, -- soul orb
		{ 3034, chance = 18, count = 30 }, -- talon
		{ 5911, chance = 17, count = 10 }, -- red piece of cloth
		{ 3017, chance = 17 }, -- silver brooch
		{ 5912, chance = 15, count = 10 }, -- blue piece of cloth
		{ 5909, chance = 15, count = 10 }, -- white piece of cloth
		{ 5910, chance = 14, count = 10 }, -- green piece of cloth
		{ 5914, chance = 14, count = 10 }, -- yellow piece of cloth
		{ 5913, chance = 12, count = 10 }, -- brown piece of cloth
		{ 5954, chance = 9.7, count = 2 }, -- demon horn
		{ 3079, chance = 8.7 }, -- boots of haste
		{ 3057, chance = 6 }, -- amulet of loss
		{ 3554, chance = 4.5 }, -- steel boots
		{ 3555, chance = 1.5 }, -- golden boots
		{ 3076, chance = 0.034 }, -- crystal ball. ASSUMED(15.40): the chance
		{ "blue gem", chance = 0.034 }, -- ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 0.034 }, -- ASSUMED(15.40): the chance
		{ "onyx arrow", chance = 0.034, count = 8 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 0.034, count = 7 }, -- ASSUMED(15.40): the chance
		{ "black pearl", chance = 0.034, count = 11 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, energy = 30, earth = 30, fire = 30, ice = 30, holy = 30, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 } },
		{ element = "life drain", damage = { 0, 500 }, chance = 10, range = 4, effect = "red magic" },
		{ element = "death", damage = { 0, 500 }, chance = 15, length = 7, spread = 3, effect = "death area" },
		{ element = "death", damage = { 0, 100 }, chance = 15, radius = 4, effect = "small clouds" },
		-- fire
		{ over_time = { condition = "fire", total = 10, every = 3 }, every = 3, chance = 20, radius = 4, effect = "explosion hit", aim = "target" },
		{ element = "mana drain", damage = { 60, 200 }, every = 1, chance = 13, radius = 5, effect = "water splash" },
	},

	armor = 45, defense = 55,
	defenses = {
		{ heals = { 40, 60 }, chance = 50, effect = "green magic" },
		{ heals = { 400, 600 }, chance = 50, effect = "green magic" },
		{ invisible = 10, every = 1, chance = 5, effect = "blue magic" },
	},
})
