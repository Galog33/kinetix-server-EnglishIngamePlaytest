monster("Mitmah Seer", {
	health = 4620, experience = 4900, speed = 140,
	outfit = { look = 1710 },
	race = "venom",
	corpse = 44671,

	bestiary = {
		number = 2461, class = "extra dimensional", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Iksupan Waterways",
	},

	retarget = { every = 2, chance = 15 },
	critical = 3,

	says = { "This dimension reeks!!", "Pamphlets at the exit only! Only one per person!", "This is the end of you!" },

	loot = {
		{ "platinum coin", count = 15 },
		{ "great mana potion", chance = 11.88 },
		{ "crystal of the mitmah", chance = 11.41 }, -- 280gp yasir
		{ "strong health potion", chance = 5.81, count = 3 },
		{ "opal", chance = 4.99 },
		{ "wand of cosmic energy", chance = 3.92 },
		{ 3039, chance = 2.28 }, -- red gem
		{ "gold-brocaded cloth", chance = 1.45 },
		{ "gold ring", chance = 1.19 },
		{ "ruby necklace", chance = 1.1 },
		{ 3038, chance = 0.57 }, -- green gem
		{ 3040, chance = 0.47 }, -- gold nugget
		{ "wooden spellbook", chance = 0.28 },
	},

	resists = { energy = -20, earth = -5, fire = 15, ice = 5, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "death", damage = { 250, 400 }, chance = 20, radius = 4, effect = "black smoke" },
		{ element = "death", damage = { 200, 400 }, chance = 20, range = 5, radius = 3, effect = "death area", aim = "target" },
		{ "mitmahseekwave", damage = { 200, 400 }, chance = 20 },
	},

	armor = 45, defense = 40, mitigation = 3.22,
	defenses = {
		{ heals = { 130, 210 }, chance = 5, effect = "blue magic" },
	},
})
