monster("Seacrest Serpent", {
	health = 3000, experience = 2900, speed = 250,
	outfit = { look = 675 },
	race = "venom",
	corpse = 21893,
	light = { level = 3, color = 212 },

	bestiary = {
		number = 1096, class = "reptile", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "rare",
		places = "Seacrest Grounds when Quara Renegades are not spawning.",
	},

	retarget = { every = 2, chance = 9 },

	shouts = { "LEAVE THESE GROUNDS...", "THE DARK TIDE WILL SWALLOW YOU..." },

	loot = {
		{ 3035, count = 5 }, -- platinum coin
		{ 21800, chance = 17.39 }, -- seacrest scale
		{ 3583, chance = 13.04 }, -- dragon ham
		{ 21801, chance = 12.04 }, -- seacrest hair
		{ 237, chance = 7.89, count = 2 }, -- strong mana potion
		{ 762, chance = 7.02, count = 17 }, -- shiver arrow
		{ 236, chance = 7.02, count = 2 }, -- strong health potion
		{ 21747, chance = 6.96 }, -- seacrest pearl
		{ 3028, chance = 5.02, count = 3 }, -- small diamond
		{ 5944, chance = 3.34 }, -- soul orb
		{ 829, chance = 2.68 }, -- glacier mask
		{ 3027, chance = 2.34, count = 3 }, -- black pearl
		{ 823, chance = 2.1 }, -- glacier kilt
		{ 819, chance = 2.02 }, -- glacier shoes
		{ 3026, chance = 1.94, count = 2 }, -- white pearl
		{ 21892, chance = 1.08 }, -- crest of the deep seas
		{ 281, chance = 1 }, -- giant shimmering pearl (green)
		{ 815, chance = 0.67 }, -- glacier amulet
		{ 8093, chance = 0.67 }, -- wand of draconia
		{ 16096, chance = 0.227 }, -- wand of defiance
	},

	resists = { physical = 10, earth = 5, fire = 20, drown = 100, ice = 100, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 120, attack = 82 },
		{ element = "death", damage = { 200, 260 }, chance = 7, range = 7, effect = "red sound", missile = "earth" },
		{ element = "life drain", damage = { 200, 285 }, chance = 11, radius = 3, effect = "red magic" },
		{ "seacrest serpent wave", damage = { 0, 284 }, chance = 30 },
		{ element = "physical", damage = { 200, 300 }, chance = 10, length = 4, spread = 3, effect = "blue magic" },
	},

	armor = 51, defense = 31, mitigation = 1.91,
	defenses = {
		{ heals = { 145, 200 }, chance = 15, effect = "blue sound" },
		{ "melee", damage = 0, chance = 10 },
	},
})
