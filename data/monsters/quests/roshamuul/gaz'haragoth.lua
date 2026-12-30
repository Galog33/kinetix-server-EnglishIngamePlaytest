monster("Gaz'Haragoth", {
	description = "Gaz'Haragoth",
	health = 350000, experience = 1000000, speed = 250,
	outfit = { look = 591 },
	race = "undead",
	corpse = 20228,
	reward_boss = true,

	boss = { number = 1003, rank = "nemesis" },

	retarget = { every = 10, chance = 20 },
	steady = 98,
	avoids = { "fire", "energy", "poison" },

	shouts = {
		"NO ONE WILL ESCAPE ME!",
		"I'LL KEEP THE ORDER UP!",
		"I've beaten tougher demons than you even know!",
		"You puny humans will be my snacks!",
	},

	loot = {
		{ "green crystal shard", chance = 26.4 },
		{ "brown crystal splinter", chance = 25.3, count = { 15, 15 } },
		{ "blue crystal shard", chance = 19.5, count = 5 },
		{ 20062, chance = 12, count = 14 }, -- cluster of solace
		{ "great health potion", chance = 10, count = { 100, 100 } }, -- ASSUMED(15.40): the chance
		{ 3043, chance = 10, count = 6 }, -- crystal coin
		{ 16124, chance = 10, count = 15 }, -- blue crystal splinter
		{ 7368, chance = 10, count = 100 }, -- assassin star
		{ 7643, chance = 10, count = 100 }, -- ultimate health potion
		{ 238, chance = 10, count = 100 }, -- great mana potion
		{ 7642, chance = 10, count = 100 }, -- great spirit potion
		{ 3041, chance = 10, count = 2 }, -- blue gem
		{ 16122, chance = 10, count = 10 }, -- green crystal splinter
		{ 16120, chance = 10, count = 15 }, -- violet crystal shard
		{ 20264, chance = 7, count = 3 }, -- unrealized dream
		{ 6528, chance = 6 }, -- infernal bolt
		{ 20278, chance = 6 }, -- demonic tapestry
		{ 5914, chance = 6 }, -- yellow piece of cloth
		{ 5911, chance = 6 }, -- red piece of cloth
		{ 281, chance = 6 }, -- giant shimmering pearl (green)
		{ 5954, chance = 6 }, -- demon horn
		{ 20274, chance = 6, unique = true }, -- nightmare horn
		{ 3052, chance = 6 }, -- life ring
		{ 20280, chance = 6 }, -- nightmare beacon
		{ 20279, chance = 6 }, -- eye pod
		{ 20277, chance = 6 }, -- psychedelic tapestry
		{ 10345, chance = 6 }, -- solitude charm
		{ 10344, chance = 6 }, -- twin sun charm
		{ 10343, chance = 6 }, -- spiritual charm
		{ 10342, chance = 6 }, -- unity charm
		{ 10341, chance = 6 }, -- phoenix charm
		{ "nightmare hook", chance = 4.69 },
		{ "magma coat", chance = 3.91 },
		{ "skull helmet", chance = 3.2 }, -- ASSUMED(15.40): the chance
		{ "boots of haste", chance = 2.34 },
		{ "giant sword", chance = 2.3 },
		{ "golden legs", chance = 2.3 },
		{ 20063, chance = 2, count = 3 }, -- dream matter
		{ 20084, chance = 1.3 }, -- umbral master bow
		{ 20276, chance = 1.1 }, -- dream warden mask
		{ 6499, chance = 1, count = 2 }, -- demonic essence
		{ 20067, chance = 1 }, -- crude umbral slayer
		{ 20070, chance = 1 }, -- crude umbral axe
		{ 20073, chance = 1 }, -- crude umbral chopper
		{ 20079, chance = 1 }, -- crude umbral hammer
		{ 20082, chance = 1 }, -- crude umbral bow
		{ 20071, chance = 1 }, -- umbral axe
		{ 20080, chance = 1 }, -- umbral hammer
		{ 20087, chance = 1 }, -- umbral master crossbow
		{ 20064, chance = 0.8 }, -- crude umbral blade
		{ 20088, chance = 0.7 }, -- crude umbral spellbook
		{ 20069, chance = 0.7 }, -- umbral master slayer
		{ 50163, chance = 0.6 }, -- crude umbral katar
		{ 20076, chance = 0.5 }, -- crude umbral mace
		{ 20074, chance = 0.5 }, -- umbral chopper
		{ 20077, chance = 0.5 }, -- umbral mace
		{ 20072, chance = 0.5 }, -- umbral master axe
		{ 50165, chance = 0.5 }, -- umbral master katar
		{ 50164, chance = 0.45 }, -- umbral katar
		{ 20085, chance = 0.4 }, -- crude umbral crossbow
		{ 20086, chance = 0.4 }, -- umbral crossbow
		{ 20066, chance = 0.3 }, -- umbral masterblade
		{ 20075, chance = 0.3 }, -- umbral master chopper
		{ 20078, chance = 0.3 }, -- umbral master mace
		{ 20083, chance = 0.25 }, -- umbral bow
		{ 20081, chance = 0.25 }, -- umbral master hammer
		{ 20068, chance = 0.2 }, -- umbral slayer
		{ 20089, chance = 0.2 }, -- umbral spellbook
		{ 20090, chance = 0.14 }, -- umbral master spellbook
		{ 20065, chance = 0.1 }, -- umbral blade
	},

	resists = { physical = 50, energy = 50, earth = 50, fire = 50, ice = 50, holy = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5000 } },
		{ element = "ice", damage = { 900, 1100 }, every = 3, chance = 35, range = 7, radius = 7, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "death", damage = { 100, 1000 }, chance = 13, length = 8, spread = 3, effect = "poff" },
		{ element = "death", damage = { 100, 800 }, chance = 19, range = 7, radius = 6, effect = "death area", missile = "sudden death", aim = "target" },
		{ "melee", damage = { 0, 1000 }, every = 1.8, chance = 40 },
		{ element = "fire", damage = { 4000, 6000 }, every = 3, chance = 30, length = 8, spread = 3, effect = "burning" },
		{ element = "fire", damage = { 1600, 3400 }, chance = 14, length = 8, spread = 3, effect = "fire area" },
		{ element = "physical", damage = { 200, 480 }, every = 2.5, chance = 20, range = 7, radius = 5, effect = "green magic" },
		{ "gaz'haragoth iceball", damage = 1000, chance = 24 },
		{ "gaz'haragoth death", every = 4, chance = 6 },
		{ "gaz'haragoth paralyze", chance = 12 },
		{ "gaz'haragoth summon", every = 1 },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 2500, 3500 }, every = 3, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.7, lasts = 6 }, every = 4, chance = 80, effect = "red magic" },
	},
})
