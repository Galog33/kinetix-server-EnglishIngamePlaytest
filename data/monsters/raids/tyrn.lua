monster("Tyrn", {
	description = "Tyrn",
	health = 12000, experience = 6900, speed = 150,
	outfit = { look = 562 },
	corpse = 18970,
	reward_boss = true,

	boss = { number = 966, rank = "nemesis" },

	retarget = { every = 2, chance = 5 },
	avoids = { "fire", "poison" },

	shouts = { "GRRR", "GRROARR" },

	loot = {
		{ 3031, count = 50 }, -- gold coin
		{ 9665 }, -- wyrm scale
		{ 3035, chance = 60, count = 8 }, -- platinum coin
		{ 3583, chance = 55, count = 3 }, -- dragon ham
		{ 7368, chance = 30, count = 5 }, -- assassin star
		{ 236, chance = 25, count = 5 }, -- strong health potion
		{ 237, chance = 25, count = 5 }, -- strong mana potion
		{ 3155, chance = 15 }, -- sudden death rune
		{ 3028, chance = 15, count = 5 }, -- small diamond
		{ 3033, chance = 15, count = 5 }, -- small amethyst
		{ 3032, chance = 15, count = 5 }, -- small emerald
		{ 3029, chance = 15, count = 5 }, -- small sapphire
		{ 9057, chance = 15, count = 5 }, -- small topaz
		{ 3030, chance = 15, count = 5 }, -- small ruby
		{ 3039, chance = 9 }, -- red gem
		{ 3037, chance = 9 }, -- yellow gem
		{ 3036, chance = 9 }, -- violet gem
		{ 3415, chance = 9 }, -- guardian shield
		{ 8045, chance = 9 }, -- hibiscus dress
		{ "wand of starstorm", chance = 5.88 },
		{ 19083, chance = 5 }, -- silver raid token
		{ 19361, chance = 3 }, -- sun mirror
		{ "lightning headband", chance = 1.9 }, -- ASSUMED(15.40): the chance
		{ "lightning robe", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "lightning legs", chance = 0.92 }, -- ASSUMED(15.40): the chance
		{ "shockwave amulet", chance = 0.5 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 100, earth = 80, fire = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 130 },
		{ drunk = 25, chance = 8, radius = 8, effect = "yellow sound" },
		{ element = "energy", damage = { 100, 190 }, chance = 33, range = 7, effect = "energy area", missile = "energy ball" },
		{ element = "energy", damage = { 200, 300 }, chance = 12, range = 7, radius = 4, effect = "explosion hit", missile = "explosion", aim = "target" },
		{ "tyrn electrify", chance = 11 },
		{ "tyrn skill reducer", chance = 14 },
	},

	armor = 58, defense = 68,
	defenses = {
		{ heals = { 200, 300 }, chance = 33, effect = "blue magic" },
		{ invisible = 10, chance = 11, effect = "energy hit" },
		{ "tyrn heal", every = 1 },
	},
})
