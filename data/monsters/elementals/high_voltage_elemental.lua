monster("High Voltage Elemental", {
	health = 1500, experience = 1500, speed = 139,
	outfit = { look = 293 },
	corpse = 8138,
	light = { level = 4, color = 143 },
	pushes_creatures = false,

	bestiary = {
		number = 1116, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "South side of the second floor of Underground Glooth Factory, Warzone 5",
	},

	retarget = false,
	avoids = { "poison" },

	loot = {
		{ 3031, count = 185 }, -- gold coin
		{ 761, count = 20, chance = 17 }, -- flash arrow
		{ 7449, chance = 8.5 }, -- crystal sword
		{ 3033, chance = 7.142, count = 3 }, -- small amethyst
		{ 3313, chance = 4.761 }, -- obsidian lance
		{ 268, chance = 4.761 }, -- mana potion
		{ 3007, chance = 3.81 }, -- crystal ring
		{ 237, chance = 3.5 }, -- strong mana potion
		{ 3051, chance = 2.39 }, -- energy ring
		{ "might ring", chance = 0.885 },
		{ "spellbook of warding", chance = 0.531 },
		{ "wand of cosmic energy", chance = 0.487 },
		{ "lightning pendant", chance = 0.466 },
		{ "shockwave amulet", chance = 0.178 },
		{ "lightning robe", chance = 0.149 },
		{ "lightning legs", chance = 0.149 },
		{ "lightning headband", chance = 0.104 },
	},

	resists = { physical = 35, energy = 100, earth = -15, ice = 100, holy = 5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 66, attack = 70 },
		{ element = "energy", damage = { 205, 497 }, chance = 10, range = 7, radius = 2, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 201, 277 }, chance = 15, range = 7, effect = "energy hit", missile = "energy ball" },
	},

	armor = 35, defense = 11, mitigation = 2.54,
})
