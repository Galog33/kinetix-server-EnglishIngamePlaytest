monster("Lady Tenebris", {
	description = "Lady Tenebris",
	health = 250000, experience = 50000, speed = 185,
	outfit = { look = 433, head = 76, body = 95, legs = 38, feet = 94, addons = 2 },
	corpse = 6560,
	reward_boss = true,

	boss = { number = 1315, rank = "archfoe" },

	retarget = { every = 2, chance = 20 },
	steady = 98,

	says = { "May the embrace of darkness kill you!", "I'm the one and only mistress of shadows!", "Blackout!" },

	loot = {
		{ 3098 }, -- ring of healing
		{ 22721 }, -- gold token
		{ 22516 }, -- silver token
		{ "ultimate health potion", chance = 47.1, count = 18 },
		{ "blue gem", chance = 26.4 },
		{ "small emerald", chance = 12.6, count = 19 },
		{ 20062, chance = 12, count = 2 }, -- cluster of solace
		{ 3031, chance = 10, count = 50 }, -- gold coin
		{ 3035, chance = 10, count = 50 }, -- platinum coin
		{ 3033, chance = 10, count = 10 }, -- small amethyst
		{ 3028, chance = 10, count = 10 }, -- small diamond
		{ 3030, chance = 10, count = 10 }, -- small ruby
		{ 9057, chance = 10, count = 10 }, -- small topaz
		{ 238, chance = 10, count = 100 }, -- great mana potion
		{ 7642, chance = 10, count = 100 }, -- great spirit potion
		{ "violet gem", chance = 9.18 },
		{ "spellweaver's robe", chance = 6.63 },
		{ 281, chance = 6 }, -- giant shimmering pearl (green)
		{ "abyss hammer", chance = 5.37 },
		{ 16121, chance = 5, count = 5 }, -- green crystal shard
		{ 16120, chance = 5, count = 3 }, -- violet crystal shard
		{ 16119, chance = 2, count = 3 }, -- blue crystal shard
		{ 20062, chance = 2, count = 2 }, -- cluster of solace
		{ 3038, chance = 2 }, -- green gem
		{ 7440, chance = 2 }, -- mastermind potion
		{ 22195, chance = 2 }, -- onyx pendant
		{ 3006, chance = 2 }, -- ring of the sky
		{ 7451, chance = 2 }, -- shadow sceptre
		{ 3039, chance = 1 }, -- red gem
		{ 8075, chance = 1 }, -- spellbook of lost souls
		{ 8073, chance = 1 }, -- spellbook of warding
		{ 3324, chance = 1 }, -- skull staff
		{ 3037, chance = 1 }, -- yellow gem
		{ 16096, chance = 1 }, -- wand of defiance
		{ 24957, chance = 0.5, unique = true }, -- part of a rune
		{ 3341, chance = 0.2 }, -- arcane staff
		{ 24973, chance = 0.2 }, -- shadow mask
		{ 24974, chance = 0.2 }, -- shadow paint
		{ 22755, chance = 0.2 }, -- book of lies
		{ 20088, chance = 0.2 }, -- crude umbral spellbook
		{ 3021, chance = 0.2 }, -- sapphire amulet
		{ 20089, chance = 0.2 }, -- umbral spellbook
	},

	resists = { energy = 5, earth = 20, fire = 5, ice = 15, holy = 1, death = 60 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 800, 1800 } },
		{ element = "death", damage = { 1200, 1500 }, every = 6, chance = 13, length = 8, effect = "death area" },
		{ element = "death", damage = { 400, 600 }, chance = 13, radius = 4, effect = "small clouds", missile = "death", aim = "target" },
		{ "tenebris ultimate", every = 15, chance = 30 },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 600, 2700 }, every = 3, chance = 25, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
