monster("High Voltage Elemental", {
	health = 1500, experience = 1500, speed = 139,
	outfit = { look = 293 },
	corpse = 8138,
	light = { level = 4, color = 143 },
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 1116, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "South side of the second floor of Underground Glooth Factory, Warzone 5",
	},

	retarget = false,
	avoids = { "poison" },

	loot = {
		{ 3031, count = 185 }, -- gold coin
		{ 761, count = 20 }, -- flash arrow
		{ 237, chance = 7.142 }, -- strong mana potion
		{ 3033, chance = 7.142, count = 2 }, -- small amethyst
		{ 3007, chance = 7.142 }, -- crystal ring
		{ 3313, chance = 4.761 }, -- obsidian lance
		{ 268, chance = 4.761 }, -- mana potion
		{ 7449, chance = 4.761 }, -- crystal sword
	},

	resists = { physical = 35, energy = 100, earth = -15, fire = -100, ice = 100, holy = 5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 66, attack = 70 },
		{ element = "energy", damage = { 205, 497 }, chance = 10, range = 7, radius = 2, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 201, 277 }, chance = 15, range = 7, effect = "energy hit", missile = "energy ball" },
	},

	armor = 35, defense = 11, mitigation = 1.6,
})
