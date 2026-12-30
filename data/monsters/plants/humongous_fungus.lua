monster("Humongous Fungus", {
	health = 3400, experience = 2900, speed = 130,
	outfit = { look = 488 },
	corpse = 15872,

	bestiary = {
		number = 881, class = "plant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Warzone 1, Rathleton Sewers, unreachable location in Tiquanda Laboratory.",
	},

	retarget = { every = 4, chance = 15 },
	steady = 80,

	says = { "Munch munch munch!" },

	loot = {
		{ "gold coin", count = 200 },
		{ "platinum coin", chance = 999.9, count = 6 },
		{ "mushroom pie", chance = 17.13, count = 3 },
		{ "brown piece of cloth", chance = 15.12 },
		{ "drill bolt", chance = 15.12, count = 15 },
		{ "humongous chunk", chance = 10.47 },
		{ "white piece of cloth", chance = 10.23 },
		{ "strong health potion", chance = 5.04, count = 2 },
		{ "great mana potion", chance = 4.96, count = 2 },
		{ "great health potion", chance = 4.95, count = 2 },
		{ "strong mana potion", chance = 4.93, count = 2 },
		{ "mana potion", chance = 4.75, count = 3 },
		{ "blue piece of cloth", chance = 4.44 },
		{ "red piece of cloth", chance = 2.67 },
		{ "terra amulet", chance = 2.18 },
		{ "terra boots", chance = 1.95 },
		{ "angelic axe", chance = 1.42 },
		{ "terra legs", chance = 1.16 },
		{ "terra mantle", chance = 0.87 },
		{ "muck rod", chance = 0.64 },
		{ "mushroom backpack", chance = 0.02 },
		{ "mycological bow", chance = 0.14 },
	},

	resists = { energy = 15, earth = 100, fire = -10, ice = 15, holy = 5, death = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 330 } },
		{ element = "earth", damage = { 180, 350 }, chance = 15, range = 7, effect = "small plants", missile = "small earth" },
		{ leaves = "poison field", chance = 10, radius = 4 },
		-- poison
		{ over_time = { condition = "poison", total = { 500, 1000 }, every = 2 }, chance = 10, length = 8, effect = "green rings" },
		{ element = "life drain", damage = { 130, 260 }, chance = 10, length = 5, effect = "red magic" },
		-- poison
		{ over_time = { condition = "poison", total = { 400, 640 }, every = 2 }, chance = 10, range = 7, radius = 3, effect = "poison hit" },
	},

	armor = 70, mitigation = 3.22,
	defenses = {
		{ heals = { 225, 380 }, chance = 10, effect = "blue magic" },
	},
})
