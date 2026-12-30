monster("Mould Phantom", {
	health = 28000, experience = 17780, speed = 240,
	outfit = { look = 1298, head = 106, body = 60, legs = 131, feet = 116 },
	race = "undead",
	corpse = 34133,
	pushes_creatures = false,

	bestiary = {
		number = 1945, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Rotten Wasteland.",
	},

	retarget = false,
	distance = 4,

	says = { "Everything decomposes.", "I love the smell of rotten flesh.", "The earth will take you back." },

	loot = {
		{ "crystal coin", chance = 57.37 },
		{ "gold ingot", chance = 11.84 },
		{ "wand of starstorm", chance = 4.44 },
		{ "green gem", chance = 3.8 },
		{ "violet gem", chance = 3.55 },
		{ "mould heart", chance = 3.49 },
		{ "wand of defiance", chance = 2.93 },
		{ "blue gem", chance = 2.44 },
		{ "wand of voodoo", chance = 2.36 },
		{ "mould robe", chance = 2.2 },
		{ 23542, chance = 1.07 }, -- collar of blue plasma
		{ 23529, chance = 1.04 }, -- ring of blue plasma
		{ "ornate crossbow", chance = 0.84 },
		{ "crystal crossbow", chance = 0.62 },
		{ "stone skin amulet", chance = 0.104 },
		{ "bag you desire", chance = 0.0037 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -10, earth = 50 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ "poison chain", damage = { 1000, 1250 }, chance = 15, range = 7 },
		{ element = "earth", damage = { 1100, 1350 }, every = 3, chance = 20, radius = 4, effect = "green rings" },
		{ element = "holy", damage = { 1030, 1350 }, chance = 25, range = 7, effect = "holy", missile = "small holy" },
		{ element = "holy", damage = { 1100, 1300 }, chance = 25, range = 7, radius = 4, effect = "holy", missile = "small holy", aim = "target" },
		{ "extended holy chain", damage = { 400, 700 }, chance = 15, range = 7 },
	},

	armor = 100, defense = 100, mitigation = 3.92,
})
