monster("Adept of the Cult", {
	health = 430, experience = 400, speed = 95,
	outfit = { look = 194, head = 95, body = 94, legs = 94, feet = 19 },
	corpse = 18030,
	pushes_creatures = false,

	bestiary = {
		number = 254, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Goroma, Liberty Bay's deeper cult dungeon, Formorgar Mines, Magician Quarter, Forbidden Temple.",
	},

	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = { "Feel the power of the cult!", "Praise the voodoo!", "Power to the cult!" },

	loot = {
		{ 2828, chance = 0.94 }, -- book
		{ "small ruby", chance = 0.32 },
		{ "gold coin", chance = 65.52, count = 60 },
		{ 3053, chance = 0.42 }, -- time ring
		{ "silver amulet", chance = 1.02 },
		{ "hailstorm rod", chance = 0.22 },
		{ "clerical mace", chance = 1.26 },
		{ "red robe", chance = 0.08 },
		{ "pirate voodoo doll", chance = 1.73 },
		{ 6089, chance = 0.7 }, -- music sheet
		{ "lunar staff", chance = 0.12 },
		{ "amber staff", chance = 0.68 },
		{ "cultish robe", chance = 10.08 },
		{ "cultish symbol", chance = 0.09 },
		{ "rope belt", chance = 10 },
		{ "broken key ring", chance = 0.12 },
	},

	resists = { energy = -5, earth = 40, ice = 20, holy = 30, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 }, over_time = { condition = "poison", total = 2, every = 4 } },
		{ element = "life drain", damage = { 70, 150 }, chance = 20, range = 7, effect = "poison area", missile = "poison" },
		{ drunk = 4, chance = 10, range = 7, radius = 1, effect = "holy", missile = "holy", aim = "target" },
	},

	armor = 33, defense = 20, mitigation = 1.13,
	defenses = {
		{ heals = { 45, 60 }, every = 3, chance = 20, effect = "blue magic" },
		{ invisible = 10, chance = 10, effect = "yellow rings" },
	},

	summons = {
		most = 2,
		{ "Ghoul", chance = 10 },
	},
})
