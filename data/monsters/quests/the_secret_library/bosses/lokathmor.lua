monster("Lokathmor", {
	description = "Lokathmor",
	health = 300000, experience = 100000, speed = 115,
	outfit = { look = 1062, head = 22, body = 57, legs = 79, feet = 77 },
	corpse = 7893,
	reward_boss = true,

	boss = { number = 1574, rank = "archfoe" },

	retarget = { every = 2, chance = 4 },
	prefers = { nearest = 100 },
	steady = 98,

	loot = {
		{ "platinum coin", chance = 90, count = 63 },
		{ "crystal coin", chance = 70, count = 4 },
		{ "great mana potion", chance = 70, count = 18 },
		{ "great spirit potion", chance = 70, count = 18 },
		{ "ultimate mana potion", chance = 70, count = 12 },
		{ "ultimate health potion", chance = 70, count = 18 },
		{ "mastermind potion", chance = 70, count = 2 },
		{ "onyx chip", chance = 70, count = 12 },
		{ "small emerald", chance = 70, count = 12 },
		{ "small amethyst", chance = 70, count = 12 },
		{ "small diamond", chance = 70, count = 12 },
		{ "small ruby", chance = 70, count = 12 },
		{ "blue gem", chance = 70 },
		{ "demon horn", chance = 70 },
		{ "demonic essence", chance = 70 },
		{ 281, chance = 70 }, -- giant shimmering pearl (green)
		{ "green gem", chance = 70 },
		{ "magic sulphur", chance = 70 },
		{ "stone skin amulet", chance = 70 },
		{ "gold token", chance = 61, count = { 5, 5 } }, -- ASSUMED(15.40): the chance
		{ "ultimate spirit potion", chance = 30, count = { 4, 4 } }, -- ASSUMED(15.40): the chance
		{ "silver token", chance = 30, count = 4 },
		{ "blue robe", chance = 30 },
		{ "dreaded cleaver", chance = 30 },
		{ "wand of inferno", chance = 30 },
		{ "bullseye potion", chance = 29 },
		{ "haunted blade", chance = 29 },
		{ "berserk potion", chance = 29, count = { 2, 2 } },
		{ "slightly rusted shield", chance = 26.67 },
		{ "small topaz", chance = 25.8 },
		{ "slightly rusted helmet", chance = 21.9 },
		{ "crystallized anger", chance = 11 }, -- ASSUMED(15.40): the chance
		{ "ominous book", chance = 9.68 },
		{ "yellow gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "giant emerald", chance = 4.1 }, -- ASSUMED(15.40): the chance
		{ "boots of haste", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "wand of cosmic energy", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "sturdy book", chance = 1 },
		{ "spellweaver's robe", chance = 0.85 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -5, earth = -15, fire = 30, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 150, attack = 250 },
		{ element = "life drain", damage = { 1100, 2800 }, chance = 8, range = 7, radius = 5, effect = "blood", missile = "whirling axe", aim = "target" },
		{ element = "death", damage = { 800, 1900 }, every = 1, chance = 8, radius = 9, effect = "death area" },
		-- poison
		{ over_time = { condition = "poison", total = { 1100, 2500 }, every = 5 }, every = 5, chance = 18, effect = "poison hit" },
		{ element = "earth", damage = { 255, 1000 }, every = 1, chance = 20, range = 7, radius = 6, effect = "energy loss" },
		{ element = "physical", damage = { 90, 200 }, chance = 8, range = 7, effect = "explosion", missile = "whirling axe" },
	},

	armor = 40, defense = 40,

	summons = {
		most = 5,
		{ "demon blood", chance = 10 },
	},
})
