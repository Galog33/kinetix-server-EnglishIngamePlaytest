monster("Soul of Dragonking Zyrtarch", {
	description = "soul of Dragonking Zyrtarch",
	health = 150000, experience = 70000, speed = 250,
	outfit = { look = 938 },
	race = "fire",
	corpse = 25065,
	reward_boss = true,

	boss = { number = 1289, rank = "archfoe" },

	retarget = false,
	events = { "ForgottenKnowledgeBossDeath" },

	says = { "What have you done!?" },

	loot = {
		{ 22721 }, -- gold token
		{ 22516 }, -- silver token
		{ 3031, chance = 97, count = 100 }, -- gold coin
		{ 3031, chance = 97, count = 100 }, -- gold coin
		{ 3037, chance = 1 }, -- yellow gem
		{ 5882, chance = 5 }, -- red dragon scale
		{ 5889, chance = 0.5 }, -- piece of draconian steel
		{ 9067, chance = 0.5 }, -- crystal of power
		{ 11688, chance = 0.3 }, -- shield of corruption
		{ 9057, chance = 3, count = 5 }, -- small topaz
		{ 3032, chance = 3, count = 5 }, -- small emerald
		{ 9058, chance = 0.5 }, -- gold ingot
		{ 10391, chance = 0.1 }, -- drachaku
		{ 3033, chance = 3, count = 5 }, -- small amethyst
		{ 8021, chance = 0.5 }, -- modified crossbow
		{ 3041, chance = 1 }, -- blue gem
		{ 7642, chance = 3, count = 3 }, -- great spirit potion
		{ 3400, chance = 0.015, unique = true }, -- dragon scale helmet
		{ 3039, chance = 1 }, -- red gem
		{ 16120, chance = 3, count = 5 }, -- violet crystal shard
		{ 16121, chance = 3, count = 5 }, -- green crystal shard
		{ 5887, chance = 0.5 }, -- piece of royal steel
		{ 238, chance = 3, count = 3 }, -- great mana potion
		{ 3038, chance = 1 }, -- green gem
		{ 5948, chance = 5 }, -- red dragon leather
		{ 5904, chance = 0.5 }, -- magic sulphur
		{ 24955, chance = 0.5, unique = true }, -- part of a rune
		{ 16119, chance = 3, count = 5 }, -- blue crystal shard
		{ 281, chance = 0.5 }, -- giant shimmering pearl (green)
		{ 7643, chance = 3, count = 3 }, -- ultimate health potion
		{ 8074, chance = 0.5 }, -- spellbook of mind control
		{ 11692, chance = 0.3, unique = true }, -- snake god's sceptre
		{ 3035, chance = 90, count = 6 }, -- platinum coin
		{ 3030, chance = 3, count = 5 }, -- small ruby
	},

	resists = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 112, attack = 85 },
		{ element = "fire", damage = { 110, 495 }, chance = 20, range = 7, effect = "fire area", missile = "fire" },
		{ element = "fire", damage = { 110, 495 }, chance = 20, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "mana drain", damage = { 110, 495 }, chance = 20, radius = 8, effect = "blue magic" },
		{ "charged energy elemental electrify", damage = 1100, chance = 15 },
		{ element = "energy", damage = { 710, 895 }, chance = 15, length = 9, spread = 4, effect = "energy area" },
		{ element = "fire", damage = { 710, 895 }, chance = 15, length = 9, spread = 4, effect = "burning" },
		{ element = "fire", damage = { 710, 895 }, chance = 15, length = 9, spread = 3, effect = "fire area" },
	},

	armor = 52, defense = 64,
	defenses = {
		{ heals = { 450, 550 }, chance = 15, effect = "blue magic" },
	},
})
