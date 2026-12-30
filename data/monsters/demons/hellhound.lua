monster("Hellhound", {
	health = 7500, experience = 5440, speed = 180,
	outfit = { look = 240 },
	corpse = 6331,
	light = { level = 3, color = 206 },

	bestiary = {
		number = 294, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Pits of Inferno (Infernatil's Throneroom), The Inquisition Quest Area, Hellgorge, Roshamuul Prison, Chyllfroest, Oramond Dungeon, The Extension Site and Asura Vaults.",
	},

	steady = 70,

	shouts = { "GROOOOWL!" },

	loot = {
		{ 3035, chance = 88, count = 7 }, -- platinum coin
		{ 238, chance = 26.4, count = 3 }, -- great mana potion
		{ 3582, chance = 26.4, count = 14 }, -- ham
		{ 7368, chance = 22, count = 10 }, -- assassin star
		{ 6558, chance = 17.6, count = 2 }, -- flask of demonic blood
		{ 6499, chance = 17.6 }, -- demonic essence
		{ 7642, chance = 17.6 }, -- great spirit potion
		{ 9637, chance = 17.6 }, -- hellhound slobber
		{ 5944, chance = 17.6 }, -- soul orb
		{ 7643, chance = 14.08 }, -- ultimate health potion
		{ 16131, chance = 11 }, -- blazing bone
		{ 3027, chance = 10.3, count = 4 }, -- black pearl
		{ 9636, chance = 8.8 }, -- fiery heart
		{ 5925, chance = 8.8 }, -- hardened bone
		{ 3071, chance = 7.97 }, -- wand of inferno
		{ 3318, chance = 6.6 }, -- knight axe
		{ 3280, chance = 6.16 }, -- fire sword
		{ 5914, chance = 5.28 }, -- yellow piece of cloth
		{ 5910, chance = 4.4 }, -- green piece of cloth
		{ 3039, chance = 3.96 }, -- red gem
		{ 3032, chance = 3.41, count = 3 }, -- small emerald
		{ 5911, chance = 3.37 }, -- red piece of cloth
		{ 9057, chance = 3.01, count = 3 }, -- small topaz
		{ 3030, chance = 2.96, count = 3 }, -- small ruby
		{ 817, chance = 2.64 }, -- magma amulet
		{ 9058, chance = 2.52 }, -- gold ingot
		{ 7426, chance = 1.76 }, -- amber staff
		{ 818, chance = 1.32 }, -- magma boots
		{ 821, chance = 1.3 }, -- magma legs
		{ 3037, chance = 0.973 }, -- yellow gem
		{ 3281, chance = 0.88 }, -- giant sword
		{ 3038, chance = 0.88 }, -- green gem
		{ 7421, chance = 0.88 }, -- onyx flail
		{ 6553, chance = 0.88 }, -- ruthless axe
		{ 3116, chance = 0.792 }, -- big bone
		{ 827, chance = 0.792 }, -- magma monocle
		{ 826, chance = 0.704 }, -- magma coat
		{ 4871, chance = 0.352 }, -- explorer brooch
	},

	resists = { energy = 10, earth = 20, fire = 100, ice = -5, holy = -5 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 520 }, over_time = { condition = "poison", total = 800, every = 4 } },
		{ element = "earth", damage = { 300, 700 }, chance = 5, length = 8, spread = 3, effect = "biting plant" },
		{ element = "death", damage = { 395, 498 }, chance = 10, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "fire", damage = { 350, 660 }, chance = 10, length = 8, spread = 3, effect = "fire area" },
		{ element = "life drain", damage = { 350, 976 }, chance = 10, length = 8, spread = 3, effect = "red magic" },
		{ element = "fire", damage = { 200, 403 }, chance = 10, radius = 1, effect = "burning", aim = "target" },
		{ element = "earth", damage = { 300, 549 }, chance = 5, range = 7, effect = "poison area", missile = "poison" },
	},

	armor = 60, defense = 40, mitigation = 4.39,
	defenses = {
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
		{ heals = { 220, 425 }, chance = 20, effect = "blue magic" },
	},
})
