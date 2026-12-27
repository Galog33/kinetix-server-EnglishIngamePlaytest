monster("Vexclaw", {
	health = 8500, experience = 6248, speed = 135,
	outfit = { look = 854 },
	race = "fire",
	corpse = 22776,

	bestiary = {
		number = 1197, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "The Dungeons of The Ruthless Seven.",
	},

	retarget = { every = 4, chance = 20 },
	steady = 70,
	avoids = { "energy" },

	says = { "Weakness must be culled!", "Power is miiiiine!" },

	loot = {
		{ "gold coin", chance = 89, count = 200 },
		{ "platinum coin", chance = 89, count = 6 },
		{ "great spirit potion", chance = 23.149, count = 5 },
		{ "great mana potion", chance = 22.437, count = 5 },
		{ "vexclaw talon", chance = 19.135 },
		{ "demonic essence", chance = 18.45 },
		{ "ultimate health potion", chance = 17.764, count = 5 },
		{ "fire mushroom", chance = 17.747, count = 6 },
		{ "golden sickle", chance = 16.857 },
		{ "purple tome", chance = 16.42 },
		{ "small amethyst", chance = 8.98, count = 5 },
		{ "small topaz", chance = 8.713, count = 5 },
		{ "small emerald", chance = 8.695, count = 5 },
		{ "small ruby", chance = 8.535, count = 5 },
		{ "talon", chance = 4.806 },
		{ "yellow gem", chance = 4.53 },
		{ "wand of voodoo", chance = 4.397 },
		{ 3039, chance = 4.21 }, -- red gem
		{ "ice rapier", chance = 4.21 },
		{ "fire axe", chance = 3.133 },
		{ "might ring", chance = 2.002 },
		{ "giant sword", chance = 1.673 },
		{ 3049, chance = 1.593 }, -- stealth ring
		{ 3051, chance = 1.593 }, -- energy ring
		{ "rift lance", chance = 1.21 },
		{ 3098, chance = 1.175 }, -- ring of healing
		{ "platinum amulet", chance = 0.837 },
		{ "devil helmet", chance = 0.463 },
		{ "rift crossbow", chance = 0.329 },
		{ "rift bow", chance = 0.329 },
		{ "rift shield", chance = 0.329 },
		{ "demon shield", chance = 0.329 },
		{ "magic plate armor", chance = 0.062 },
		{ "golden legs", chance = 0.044 },
		{ "demonrage sword", chance = 0.027 },
	},

	resists = { physical = 5, energy = 10, earth = 40, fire = 75, ["life drain"] = 100, drown = 100, ice = -5, holy = -10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 75, attack = 150 },
		{ element = "mana drain", damage = { 0, 120 }, chance = 10, range = 7 },
		{ element = "fire", damage = { 150, 250 }, chance = 20, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ "choking fear drown", chance = 20 },
		{ element = "death", damage = { 150, 400 }, chance = 20, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "life drain", damage = { 50, 200 }, chance = 10, length = 8, effect = "purple energy" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 1, missile = "fire", aim = "target" },
		{ element = "life drain", damage = { 300, 490 }, chance = 10, length = 8, effect = "purple energy" },
		{ "energy strike", damage = { 210, 300 }, chance = 10, range = 1 },
		{ slows = { by = 0.3, lasts = 30 }, chance = 15, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 55, defense = 55,
	defenses = {
		{ heals = { 180, 250 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
