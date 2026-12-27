monster("Dreadbeast", {
	health = 800, experience = 250, speed = 68,
	outfit = { look = 101, head = 20, body = 30, legs = 40, feet = 50 },
	race = "undead",
	corpse = 4212,
	mana = 800, convinceable = true, pushes_creatures = false,

	retarget = { every = 60, chance = 10 },
	prefers = { nearest = 100 },
	steady = 80,
	avoids = { "fire" },

	loot = {
		{ "gold coin", chance = 11.69, count = 88 },
		{ 3115, chance = 8.23 }, -- bone
		{ "plate armor", chance = 2.81 },
		{ 3114, chance = 2.81 }, -- skull
		{ 3116, chance = 1.95 }, -- big bone
		{ "bone club", chance = 1.52 },
		{ "bone shield", chance = 1.52 },
		{ "health potion", chance = 0.87 },
		{ "green mushroom", chance = 0.65 },
		{ "hardened bone", chance = 0.65 },
	},

	resists = { physical = 30, energy = 15, earth = 100, fire = 55, ["life drain"] = 100, drown = 75, ice = 40, holy = -50, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ "dreadbeast skill reducer", every = 3, chance = 15, range = 1 },
		{ element = "drown", damage = { 70, 90 }, every = 1, chance = 15, range = 1, effect = "energy loss", missile = "ice" },
		{ element = "life drain", damage = { 150, 250 }, chance = 20, radius = 1, effect = "purple energy", missile = "sudden death", aim = "target" },
	},

	armor = 34, defense = 36,
	defenses = {
		{ heals = { 35, 65 }, every = 5, chance = 20, effect = "blue magic" },
	},
})
