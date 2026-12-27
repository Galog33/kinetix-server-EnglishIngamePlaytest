monster("Sulphur Scuttler", {
	description = "Sulphur Scuttler",
	health = 1300, experience = 900, speed = 100,
	outfit = { look = 352 },
	race = "venom",
	corpse = 11571,
	light = { level = 2, color = 66 },
	reward_boss = true, pushes_creatures = false,

	avoids = { "fire", "energy" },

	loot = {
		{ 3035, chance = 98.33, count = 10 }, -- platinum coin
		{ 9640, chance = 50 }, -- poisonous slime
		{ 10305, chance = 75 }, -- lump of earth
		{ 10315, chance = 96.67 }, -- sulphurous stone
		{ 11703 }, -- brimstone shell
		{ 237, chance = 71.67 }, -- strong mana potion
		{ 236, chance = 75 }, -- strong health potion
		{ 11702 }, -- brimstone fangs
		{ 3032, chance = 65, count = 4 }, -- small emerald
		{ 5904, chance = 81.67 }, -- magic sulphur
		{ 3049, chance = 46.67 }, -- stealth ring
		{ 3055, chance = 20 }, -- platinum amulet
	},

	resists = { fire = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ slows = { by = 0.6, lasts = 10 }, chance = 20, range = 7, effect = "death area", missile = "death" },
		{ element = "earth", damage = { 0, 394 }, chance = 5, radius = 6, effect = "small plants" },
		{ element = "mana drain", damage = { 0, 200 }, chance = 10, length = 6, spread = 3, effect = "poison hit" },
		{ element = "earth", damage = { 0, 120 }, chance = 15, length = 8, spread = 3, effect = "yellow rings" },
	},

	armor = 25, defense = 25,
})
