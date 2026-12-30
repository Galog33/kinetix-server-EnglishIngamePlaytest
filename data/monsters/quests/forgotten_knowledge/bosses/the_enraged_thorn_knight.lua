monster("The Enraged Thorn Knight", {
	description = "the enraged Thorn Knight",
	health = 90000, experience = 30000, speed = 175,
	outfit = { look = 512, head = 80, body = 100, legs = 6, feet = 119, addons = 3 },
	corpse = 111,
	reward_boss = true,

	boss = { number = 1297, rank = "archfoe" },

	retarget = false,
	flees_below = 15,

	says = { "You've killed my only friend!", "You will pay for this!" },
	shouts = { "NOOOOO!" },

	loot = {
		{ "knight axe" },
		{ 3098 }, -- ring of healing
		{ 22721 }, -- gold token
		{ 22516 }, -- silver token
		{ 3031, chance = 50.32, count = 165 }, -- gold coin
		{ 3035, chance = 50.32, count = 30 }, -- platinum coin
		{ 238, chance = 22.12, count = 3 }, -- great mana potion
		{ "green piece of cloth", chance = 20.5 },
		{ 3295, chance = 20 }, -- bright sword
		{ 7643, chance = 19.5, count = 3 }, -- ultimate health potion
		{ 7642, chance = 18.25, count = 3 }, -- great spirit potion
		{ "rusted armor", chance = 17.8 },
		{ "small diamond", chance = 16.4, count = 10 },
		{ 6499, chance = 14.46 }, -- demonic essence
		{ 7439, chance = 14.46 }, -- berserk potion
		{ 7443, chance = 14.46 }, -- bullseye potion
		{ 16119, chance = 9.66, count = 5 }, -- blue crystal shard
		{ 16120, chance = 9.66, count = 5 }, -- violet crystal shard
		{ 16121, chance = 9.66, count = 5 }, -- green crystal shard
		{ 3032, chance = 9.66, count = 5 }, -- small emerald
		{ "spiked squelcher", chance = 8.05 },
		{ "violet gem", chance = 7.47 },
		{ 3030, chance = 7.36, count = 5 }, -- small ruby
		{ 9057, chance = 7.35, count = 5 }, -- small topaz
		{ 3033, chance = 7.15, count = 5 }, -- small amethyst
		{ 281, chance = 7 }, -- giant shimmering pearl (green)
		{ 5887, chance = 5.909, count = 2 }, -- piece of royal steel
		{ "royal helmet", chance = 5.75 },
		{ "haunted blade", chance = 5.17 },
		{ 3041, chance = 5 }, -- blue gem
		{ 3038, chance = 5 }, -- green gem
		{ 3037, chance = 5 }, -- yellow gem
		{ "flask of warrior's sweat", chance = 2.87 },
		{ "thorn seed", chance = 2.36 },
		{ 3039, chance = 2.2 }, -- red gem
		{ "ruthless axe", chance = 1.57 },
		{ 3436, chance = 1 }, -- medusa shield
		{ 5875, chance = 1 }, -- sniper gloves
		{ 5884, chance = 1 }, -- spirit container
		{ 20203, chance = 1 }, -- trapped bad dream monster
		{ 5014, chance = 0.5 }, -- mandrake
		{ 9302, chance = 0.5 }, -- sacred tree amulet
		{ 8052, chance = 0.5 }, -- swamplair armor
		{ 24954, chance = 0.5, unique = true }, -- part of a rune
		{ 7453, chance = 0.1 }, -- executioner
		{ 24966, chance = 0.1 }, -- forbidden fruit
	},

	resists = { death = 100 },
	absorbs = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 600, 1000 } },
		{ element = "life drain", damage = { 400, 700 }, chance = 12, length = 4, effect = "poff" },
		{ element = "mana drain", damage = { 1400, 1700 }, chance = 12, length = 9, effect = "biting plant" },
		{ element = "death", damage = { 400, 700 }, chance = 12, length = 9, effect = "death area" },
		{ element = "physical", damage = { 200, 250 }, chance = 20, radius = 10, effect = "blocked hit" },
	},

	armor = 60, defense = 60,
	defenses = {
		{ heals = { 1550, 2550 }, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.62, lasts = 4 }, every = 1, chance = 12, effect = "red magic" },
	},
})
