monster("Mazoran", {
	description = "Mazoran",
	health = 290000, experience = 500000, speed = 200,
	outfit = { look = 842, head = 77, body = 79, legs = 78, feet = 94, addons = 3 },
	race = "fire",
	corpse = 22495,

	boss = { number = 1186, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	flees_below = 1,

	loot = {
		{ 22516, chance = 1000 }, -- silver token
		{ 3031, chance = 98, count = 200 }, -- gold coin
		{ 7642, chance = 46.1, count = 5 }, -- great spirit potion
		{ 16125, chance = 23, count = 5 }, -- cyan crystal fragment
		{ 16126, chance = 23, count = 5 }, -- red crystal fragment
		{ 16127, chance = 23, count = 5 }, -- green crystal fragment
		{ 238, chance = 23, count = 5 }, -- great mana potion
		{ 7643, chance = 23, count = 5 }, -- ultimate health potion
		{ 281, chance = 14, count = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 14, count = 5 }, -- giant shimmering pearl (brown)
		{ "flask of demonic blood", chance = 12 }, -- ASSUMED(15.40): the chance
		{ 3026, chance = 12, count = 8 }, -- white pearl
		{ 3029, chance = 12, count = 9 }, -- small sapphire
		{ 6499, chance = 11 }, -- demonic essence
		{ 3033, chance = 10, count = 5 }, -- small amethyst
		{ 9057, chance = 10, count = 8 }, -- small topaz
		{ 3035, chance = 8, count = 58 }, -- platinum coin
		{ "small ruby", chance = 7.1 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ "guardian halberd", chance = 5 }, -- ASSUMED(15.40): the chance
		{ 3051, chance = 4 }, -- energy ring
		{ "violet gem", chance = 3.9 }, -- ASSUMED(15.40): the chance
		{ 3320, chance = 3 }, -- fire axe
		{ 9058, chance = 3 }, -- gold ingot
		{ "wand of everblazing", chance = 1.2 }, -- ASSUMED(15.40): the chance
		{ 3038, chance = 1 }, -- green gem
		{ 3041, chance = 1 }, -- blue gem
		{ 7382, chance = 1 }, -- demonrage sword
		{ 817, chance = 1 }, -- magma amulet
		{ 821, chance = 1 }, -- magma legs
		{ 826, chance = 1 }, -- magma coat
		{ "rift shield", chance = 0.67 }, -- ASSUMED(15.40): the chance
		{ "maimer", chance = 0.5 }, -- ASSUMED(15.40): the chance
		{ 22760, chance = 0.5 }, -- impaler of the igniter
		{ 3442, chance = 0.5, unique = true }, -- tempest shield
		{ 22866, chance = 0.5 }, -- rift bow
		{ 22867, chance = 0.5 }, -- rift crossbow
	},

	resists = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1500, 2500 } },
		{ element = "fire", damage = { 500, 1000 }, every = 3, chance = 20, length = 10, spread = 3, effect = "burning" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 25, radius = 7, effect = "red magic" },
		{ element = "fire", damage = { 300, 700 }, chance = 15, radius = 5, effect = "burning" },
		{ element = "death", damage = { 500, 800 }, chance = 20, length = 10, spread = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 500, 800 }, chance = 20, length = 8, spread = 3, effect = "fire attack" },
	},

	armor = 125, defense = 125,
	defenses = {
		{ heals = { 2090, 4500 }, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.7, lasts = 6 }, chance = 35, effect = "green magic" },
		{ "mazoran fire", every = 30, chance = 45 },
	},
})
