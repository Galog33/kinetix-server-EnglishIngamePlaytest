monster("Stabilizing Reality Reaver", {
	health = 2500, experience = 1950, speed = 155,
	outfit = { look = 879 },
	race = "venom",
	corpse = 23412,

	bestiary = {
		number = 1266, class = "extra dimensional", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Otherworld (Edron)",
	},

	retarget = { every = 2, chance = 25 },

	says = { "Ssshhh!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 4 }, -- platinum coin
		{ 239, chance = 14.2 }, -- great health potion
		{ 7642, chance = 14 }, -- great spirit potion
		{ 238, chance = 12.7 }, -- great mana potion
		{ 23545, chance = 11.2 }, -- energy drink
		{ 23535, chance = 10.9 }, -- energy bar
		{ 23501, chance = 9.9 }, -- condensed energy
		{ 23524, chance = 8.3 }, -- small energy ball
		{ 23506, chance = 8 }, -- plasma pearls
		{ 16124, chance = 3.75, count = 2 }, -- blue crystal splinter
		{ 16126, chance = 3.4 }, -- red crystal fragment
		{ 16120, chance = 3.4 }, -- violet crystal shard
		{ 16119, chance = 1.9 }, -- blue crystal shard
		{ 3039, chance = 1.5 }, -- red gem
		{ 8092, chance = 1.1 }, -- wand of starstorm
		{ "lightning headband", chance = 0.137 },
		{ "focus cape", chance = 0.121 },
	},

	resists = { energy = 70, earth = -10, fire = 15, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "energy", damage = { 180, 300 }, chance = 20, range = 5, radius = 5, effect = "purple energy", missile = "energy ball", aim = "target" },
		{ "reality reaver wave", damage = { 200, 350 }, chance = 20 },
		{ element = "physical", damage = { 80, 200 }, chance = 20, radius = 3, effect = "stun" },
	},

	armor = 46, defense = 45, mitigation = 2.49,
	defenses = {
		{ invisible = 10, chance = 15, effect = "poff" },
		{ heals = { 80, 210 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.33, lasts = 8 }, chance = 10, effect = "hit area" },
	},
})
