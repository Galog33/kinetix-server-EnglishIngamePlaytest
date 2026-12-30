monster("Acolyte of the Cult", {
	health = 390, experience = 300, speed = 100,
	outfit = { look = 194, head = 95, body = 100, legs = 100, feet = 19 },
	corpse = 18038,
	pushes_creatures = false,

	bestiary = {
		number = 253, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Goroma, Deeper Cult Cave, Formorgar Mines, Magician Quarter, Forbidden Temple.",
	},

	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = { "Praise the voodoo!", "Power to the cult!", "Feel the power of the cult!" },

	loot = {
		{ 2828, chance = 0.73 }, -- book
		{ "gold coin", chance = 66.94, count = 40 },
		{ "small emerald", chance = 0.55 },
		{ 3052, chance = 0.56 }, -- life ring
		{ "terra rod", chance = 0.25 },
		{ "dragon necklace", chance = 1.05 },
		{ "morning star", chance = 4.99 },
		{ "pirate voodoo doll", chance = 1.06 },
		{ 6088, chance = 0.48 }, -- music sheet
		{ "cultish robe", chance = 8.07 },
		{ "cultish symbol", chance = 0.04 },
		{ "rope belt", chance = 10.42 },
		{ "broken key ring", chance = 0.06 },
	},

	resists = { physical = -10, energy = -10, earth = 20, ice = 20, holy = 20, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, over_time = { condition = "poison", total = 2, every = 4 } },
		{ element = "life drain", damage = { 60, 120 }, chance = 20, range = 7, radius = 1, effect = "red magic", missile = "poison", aim = "target" },
		{ drunk = 3, chance = 5, range = 7, radius = 1, effect = "holy", missile = "holy", aim = "target" },
	},

	armor = 30, defense = 15, mitigation = 1.78,
	defenses = {
		{ heals = { 40, 60 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "Skeleton", chance = 10 },
	},
})
