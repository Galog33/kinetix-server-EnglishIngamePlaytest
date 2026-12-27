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
	events = { "InquisitionBossDeath" },

	says = {
		"You can't run or hide forever!",
		"I'm the executioner of the Seven!",
		"The final punishment awaits you!",
		"The judgement is guilty! The sentence is death!",
	},

	loot = {
		{ "gold coin", chance = 50, count = 190 },
		{ "platinum coin", chance = 20, count = 26 },
		{ "orb", chance = 16.666 },
		{ "life crystal", chance = 16.666 },
		{ "mind stone", chance = 20 },
		{ "spike sword", chance = 9.09 },
		{ "fire sword", chance = 14.285 },
		{ "giant sword", chance = 7.692 },
		{ 3307, chance = 11.111 }, -- scimitar
		{ "warrior helmet", chance = 20 },
		{ "strange helmet", chance = 8.333 },
		{ "crown helmet", chance = 6.25 },
		{ "royal helmet", chance = 20 },
		{ "brown mushroom", chance = 50, count = 30 },
		{ "mysterious voodoo skull", chance = 12.5 },
		{ "skull helmet", chance = 20 },
		{ "iron ore", chance = 33.333 },
		{ 5884, chance = 4.761 }, -- spirit container
		{ "flask of warrior's sweat", chance = 5.555 },
		{ "enchanted chicken wing", chance = 7.692 },
		{ "huge chunk of crude iron", chance = 14.285 },
		{ "hardened bone", chance = 25, count = 20 },
		{ "demon horn", chance = 8.333, count = 2 },
		{ 6103, chance = 2.063 }, -- unholy book
		{ "demonic essence" },
		{ 7385, chance = 10 }, -- crimson sword
		{ "thaian sword", chance = 25 },
		{ "dragon slayer", chance = 8.333 },
		{ "runed sword", chance = 6.666 },
		{ "great mana potion", chance = 20 },
		{ "great health potion", chance = 20 },
		{ "great spirit potion", chance = 20 },
		{ "ultimate health potion", chance = 20 },
		{ 8894, chance = 20 }, -- heavily rusted armor
		{ "gold ingot", chance = 16.666 },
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
