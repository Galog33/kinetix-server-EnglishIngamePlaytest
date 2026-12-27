monster("Swamp Troll", {
	health = 55, experience = 25, speed = 64,
	outfit = { look = 76 },
	race = "venom",
	corpse = 6018,
	mana = 320, summonable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 76, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Port Hope Swamp Trolls, Venore Swamp Troll Cave, all around north area of Port Hope, small spawn north-west of Venore and in cave south-east of Thais, also one in Foreigner Quarter.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Me strong! Me ate spinach!", "Groar!", "Grrrr" },

	loot = {
		{ 2920, chance = 15 }, -- torch
		{ "gold coin", chance = 50.3, count = 5 },
		{ "mouldy cheese", chance = 10 },
		{ "spear", chance = 13 },
		{ "fishing rod", chance = 0.06 },
		{ "leather boots", chance = 9.5 },
		{ 3578, chance = 60 }, -- fish
		{ "troll green", chance = 1.2 },
		{ 5901, chance = 2.14 }, -- wood
		{ "swamp grass", chance = 3.1 },
		{ "medicine pouch", chance = 2.16 },
	},

	resists = { earth = 15, fire = -5 },

	attacks = {
		{ "melee", damage = { 0, 13 }, over_time = { condition = "poison", total = 1, every = 4 } },
	},

	armor = 6, defense = 15, mitigation = 0.25,
})
