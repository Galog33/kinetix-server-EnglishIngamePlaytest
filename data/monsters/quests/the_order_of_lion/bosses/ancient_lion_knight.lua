monster("Ancient Lion Knight", {
	health = 9100, experience = 8100, speed = 130,
	outfit = { look = 1071, head = 57, body = 78, legs = 76, feet = 76, addons = 1 },
	corpse = 28621,
	reward_boss = true,

	prefers = { nearest = 100 },
	steady = 70,
	side = "lion usurper", fights = { "player", "lion" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "dirty fur", chance = 53.75 },
		{ "ham", chance = 53.75 },
		{ "dirty cape", chance = 30.2 },
		{ 3114, chance = 28.75 }, -- skull
		{ "knife", chance = 25 },
		{ "broken helmet", chance = 23.75 },
		{ "bug meat", chance = 19.4 },
		{ "dark armor", chance = 18.75 },
		{ "combat knife", chance = 8.75 },
		{ 3130, chance = 8.3 }, -- twigs
		{ "plate armor", chance = 7.5 },
		{ "studded shield", chance = 7.5 },
		{ "big bone", chance = 5 },
		{ "cape", chance = 5 },
		{ "life preserver", chance = 3.75 },
		{ "dark shield", chance = 2 },
		{ "fishbone", chance = 1.7 },
		{ "dwarven shield", chance = 1.25 },
		{ "lion spangenhelm", chance = 0.035 },
		{ "lion plate", chance = 0.035 },
		{ "lion shield", chance = 0.035 },
		{ "lion longsword", chance = 0.035 },
		{ "lion hammer", chance = 0.035 },
		{ "lion axe", chance = 0.035 },
		{ "lion longbow", chance = 0.035 },
		{ "lion spellbook", chance = 0.035 },
		{ "lion wand", chance = 0.035 },
		{ "lion amulet", chance = 0.035 },
		{ "lion rod", chance = 0.035 },
	},

	resists = { fire = 10, ice = 20, death = -30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 750 }, effect = "blood" },
		{ element = "holy", damage = { 450, 750 }, every = 6, chance = 30, length = 8, effect = "holy area" },
		{ element = "death", damage = { 400, 800 }, every = 2.75, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "death", damage = { 400, 500 }, every = 2.5, chance = 22, radius = 3, effect = "death area" },
		{ element = "ice", damage = { 250, 350 }, every = 3.3, chance = 24, length = 4, effect = "ice attack" },
		{ element = "energy", damage = { 200, 500 }, every = 3, chance = 20, radius = 4, effect = "big clouds" },
	},

	defense = 60,
	defenses = {
		{ hastens = { by = 0.16, lasts = 4 }, every = 1, chance = 10, effect = "poff" },
	},
})
