monster("Ushuriel", {
	description = "Ushuriel",
	health = 31500, experience = 10000, speed = 220,
	outfit = { look = 12, body = 57, feet = 80 },
	race = "fire",
	corpse = 6068,

	boss = { number = 415, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	steady = 85,
	avoids = { "fire", "energy", "poison" },

	says = {
		"You can't run or hide forever!",
		"I'm the executioner of the Seven!",
		"The final punishment awaits you!",
		"The judgement is guilty! The sentence is death!",
	},

	loot = {
		{ "demonic essence" },
		{ "gold coin", chance = 97.5, count = 190 },
		{ "brown mushroom", chance = 97.5, count = 30 },
		{ "iron ore", chance = 44.5 },
		{ "hardened bone", chance = 25, count = 20 },
		{ "thaian sword", chance = 25 },
		{ "mysterious voodoo skull", chance = 21.2 },
		{ "platinum coin", chance = 20, count = 26 },
		{ "mind stone", chance = 20 },
		{ "warrior helmet", chance = 20 },
		{ "royal helmet", chance = 20 },
		{ "skull helmet", chance = 20 },
		{ "great mana potion", chance = 20 },
		{ "great health potion", chance = 20 },
		{ "great spirit potion", chance = 20 },
		{ "ultimate health potion", chance = 20 },
		{ "slightly rusted armor", chance = 16.9 },
		{ "orb", chance = 16.666 },
		{ "life crystal", chance = 16.666 },
		{ "gold ingot", chance = 16.666 },
		{ "fire sword", chance = 14.285 },
		{ "huge chunk of crude iron", chance = 14.285 },
		{ 3307, chance = 11.111 }, -- scimitar
		{ 7385, chance = 10 }, -- crimson sword
		{ "spike sword", chance = 9.09 },
		{ "strange helmet", chance = 8.333 },
		{ "demon horn", chance = 8.333, count = 2 },
		{ "dragon slayer", chance = 8.333 },
		{ "giant sword", chance = 7.692 },
		{ "enchanted chicken wing", chance = 7.692 },
		{ "runed sword", chance = 6.666 },
		{ "crown helmet", chance = 6.25 },
		{ "flask of warrior's sweat", chance = 5.555 },
		{ 5884, chance = 4.761 }, -- spirit container
		{ 6103, chance = 2.063 }, -- unholy book
		{ "blue gem", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "boots of haste", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "moonlight rod", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "wand of decay", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ 3098, chance = 0.078 }, -- ring of healing. ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "might ring", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "devil helmet", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "protection amulet", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "silver amulet", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "silver dagger", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "gold ring", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ 3049, chance = 0.078 }, -- stealth ring. ASSUMED(15.40): the chance
		{ 3051, chance = 0.078 }, -- energy ring. ASSUMED(15.40): the chance
		{ 6299, chance = 0.078 }, -- death ring. ASSUMED(15.40): the chance
		{ 3046, chance = 0.078 }, -- magic light wand. ASSUMED(15.40): the chance
		{ "double axe", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "snakebite rod", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "necrotic rod", chance = 0.078 }, -- ASSUMED(15.40): the chance
		{ "onyx arrow", chance = 0.078, count = 8 }, -- ASSUMED(15.40): the chance
		{ "small amethyst", chance = 0.078, count = 17 }, -- ASSUMED(15.40): the chance
		{ "white pearl", chance = 0.078, count = 14 }, -- ASSUMED(15.40): the chance
		{ "small emerald", chance = 0.078, count = 6 }, -- ASSUMED(15.40): the chance
		{ "black pearl", chance = 0.078, count = 14 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 0.078, count = 8 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 0.078, count = 3 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, energy = 30, earth = 30, fire = 30, ["life drain"] = 100, ice = 30, holy = 25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1088 } },
		{ element = "physical", damage = { 250, 500 }, every = 1, chance = 10, length = 10, spread = 3, effect = "death area" },
		{ element = "death", damage = { 30, 760 }, every = 1, chance = 8, radius = 5, effect = "death area", missile = "death" },
		{ element = "earth", damage = { 200, 585 }, chance = 9, length = 8, spread = 3, effect = "small plants" },
		{ element = "ice", damage = { 0, 430 }, every = 1, chance = 8, radius = 6, effect = "ice tornado" },
		{ drunk = 10, every = 3, chance = 11, radius = 6, effect = "purple sound" },
		-- energy damage
		{ over_time = { condition = "energy", total = 250, every = 2 }, chance = 15, radius = 4, effect = "energy hit" },
	},

	armor = 50, defense = 45,
	defenses = {
		{ heals = { 400, 600 }, every = 1, chance = 12, effect = "green magic" },
		{ hastens = { by = 0.4, lasts = 7 }, every = 1, chance = 4, effect = "blue magic" },
	},
})
