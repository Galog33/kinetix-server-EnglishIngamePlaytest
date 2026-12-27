monster("Jaul", {
	description = "Jaul",
	health = 90000, experience = 30000, speed = 220,
	outfit = { look = 444 },
	corpse = 13787,
	reward_boss = true,

	boss = { number = 773, rank = "bane" },

	retarget = { every = 2, chance = 50 },
	flees_below = 60, steady = 95,
	events = { "DeeplingBossDeath" },

	shouts = { "DIE!! KENH!!", "QJELL AFAR GOU JEY!!" },

	loot = {
		{ "deepling axe", chance = 1.5 },
		{ "depth calcei", chance = 1.1 },
		{ 13995, chance = 1.4 }, -- depth galea
		{ "depth lorica", chance = 0.8 },
		{ "depth claws", chance = 0.65 },
		{ "ornate chestplate", chance = 0.65, unique = true },
		{ "ornate legs", chance = 0.74 },
		{ "ornate mace", chance = 1.5 },
		{ "ornate shield", chance = 1.4 },
	},

	resists = { energy = 1, earth = 100, fire = 100, ice = 100, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 2000 }, over_time = { condition = "poison", total = 870, every = 4 } },
		{ element = "fire", damage = { 0, 1000 }, every = 2.2, chance = 19, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "mana drain", damage = { 200, 800 }, every = 3, chance = 32, range = 7, radius = 7, effect = "death area", aim = "target" },
		{ element = "earth", damage = { 0, 600 }, every = 1.3, chance = 27, radius = 3, effect = "explosion" },
		{ element = "death", damage = { 300, 900 }, every = 1.2, chance = 6, length = 8, spread = 3, effect = "death area" },
		{ element = "fire", damage = { 500, 1000 }, every = 1, chance = 5, length = 8, spread = 3, effect = "burning" },
		{ element = "ice", damage = { 1000, 2000 }, every = 1, chance = 5, length = 8, spread = 3, effect = "ice area" },
		{ element = "life drain", damage = { 500, 1000 }, every = 4, chance = 10, length = 8, spread = 3, effect = "water splash" },
		{ slows = { by = 0.7, lasts = 15 }, every = 1.9, chance = 14, range = 7, radius = 1, aim = "target" },
	},

	armor = 40, defense = 40,
	defenses = {
		{ heals = { 12000, 19000 }, every = 5, chance = 7, effect = "blue magic" },
	},
})
