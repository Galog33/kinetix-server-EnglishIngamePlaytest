monster("Soul of Dragonking Zyrtarch", {
	description = "soul of Dragonking Zyrtarch",
	health = 150000, experience = 70000, speed = 250,
	outfit = { look = 938 },
	race = "fire",
	corpse = 25065,
	reward_boss = true,

	boss = { number = 1289, rank = "archfoe" },

	retarget = false,

	says = { "What have you done!?" },

	loot = {
		{ "dragon tongue" }, -- ASSUMED(15.40): the chance
		{ 22721 }, -- gold token
		{ 22516 }, -- silver token
		{ 3031, chance = 97, count = 100 }, -- gold coin
		{ 3031, chance = 97, count = 100 }, -- gold coin
		{ 3035, chance = 90, count = 6 }, -- platinum coin
		{ "small diamond", chance = 24.4, count = 10 },
		{ "broken key ring", chance = 14 },
		{ "rusted armor", chance = 12.8 },
		{ "slightly rusted armor", chance = 8.88 },
		{ "zaoan monk robe", chance = 8.14 },
		{ "dragonbone staff", chance = 7.69 },
		{ "violet gem", chance = 6.4 },
		{ "drakinata", chance = 5.38 },
		{ 5882, chance = 5 }, -- red dragon scale
		{ 5948, chance = 5 }, -- red dragon leather
		{ "golden talon", chance = 4.62 },
		{ 9057, chance = 3, count = 5 }, -- small topaz
		{ 3032, chance = 3, count = 5 }, -- small emerald
		{ 3033, chance = 3, count = 5 }, -- small amethyst
		{ 7642, chance = 3, count = 3 }, -- great spirit potion
		{ 16120, chance = 3, count = 5 }, -- violet crystal shard
		{ 16121, chance = 3, count = 5 }, -- green crystal shard
		{ 238, chance = 3, count = 3 }, -- great mana potion
		{ 16119, chance = 3, count = 5 }, -- blue crystal shard
		{ 7643, chance = 3, count = 3 }, -- ultimate health potion
		{ 3030, chance = 3, count = 5 }, -- small ruby
		{ "dragon scale mail", chance = 2.33 },
		{ "draken boots", chance = 2.31 },
		{ "dragon crown", chance = 1.54 },
		{ 3037, chance = 1 }, -- yellow gem
		{ 3041, chance = 1 }, -- blue gem
		{ 3039, chance = 1 }, -- red gem
		{ 3038, chance = 1 }, -- green gem
		{ "great shield", chance = 0.5 }, -- ASSUMED(15.40): the chance
		{ 5889, chance = 0.5 }, -- piece of draconian steel
		{ 9067, chance = 0.5 }, -- crystal of power
		{ 9058, chance = 0.5 }, -- gold ingot
		{ 8021, chance = 0.5 }, -- modified crossbow
		{ 5887, chance = 0.5 }, -- piece of royal steel
		{ 5904, chance = 0.5 }, -- magic sulphur
		{ 24955, chance = 0.5, unique = true }, -- part of a rune
		{ 281, chance = 0.5 }, -- giant shimmering pearl (green)
		{ 8074, chance = 0.5 }, -- spellbook of mind control
		{ 11688, chance = 0.3 }, -- shield of corruption
		{ 11692, chance = 0.3, unique = true }, -- snake god's sceptre
		{ 10391, chance = 0.1 }, -- drachaku
		{ 3400, chance = 0.015, unique = true }, -- dragon scale helmet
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
