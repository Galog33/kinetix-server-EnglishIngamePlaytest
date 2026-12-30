monster("Hideous Fungus", {
	health = 4600, experience = 3700, speed = 170,
	outfit = { look = 499 },
	race = "venom",
	corpse = 16083,

	bestiary = {
		number = 891, class = "plant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Warzone 1, Rathleton Sewers, unreachable location in Tiquanda Laboratory.",
	},

	distance = 4,

	says = { "Munch munch munch!" },

	loot = {
		{ "gold coin", count = 197 },
		{ "platinum coin", count = 7 },
		{ "war hammer", chance = 4.01 },
		{ "white piece of cloth", chance = 6.43 },
		{ "green piece of cloth", chance = 3.003 },
		{ "red piece of cloth", chance = 1.82 },
		{ "blue piece of cloth", chance = 3.7 },
		{ "great mana potion", chance = 7.692 },
		{ "great health potion", chance = 7.22 },
		{ "mana potion", chance = 9.09 },
		{ "terra mantle", chance = 0.8 },
		{ "terra legs", chance = 0.92 },
		{ "terra boots", chance = 2 },
		{ "terra amulet", chance = 2 },
		{ "mushroom backpack", chance = 0.02 },
		{ "mushroom pie", chance = 14.5, count = 3 },
		{ "muck rod", chance = 0.59 },
		{ "hideous chunk", chance = 14.285 },
		{ "envenomed arrow", chance = 14.5, count = 15 },
		{ "mycological bow", chance = 0.06 },
	},

	resists = { energy = 15, earth = 100, fire = -5, ice = 15, holy = 5, death = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "earth", damage = { 250, 430 }, chance = 15, range = 7, effect = "small plants", missile = "small earth" },
		{ element = "ice", damage = { 250, 550 }, chance = 15, length = 8, effect = "ice area", missile = "snowball" },
		{ drunk = 4, chance = 10, range = 7, radius = 5, effect = "stun", missile = "small stone", aim = "target" },
		-- poison
		{ over_time = { condition = "poison", total = { 400, 640 }, every = 2 }, chance = 10, range = 7, radius = 3, effect = "poison hit" },
	},

	armor = 60, mitigation = 2.76,
	defenses = {
		{ heals = { 275, 350 }, chance = 15, effect = "blue magic" },
		{ invisible = 2, chance = 5, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "humorless fungus", chance = 10 },
	},
})
