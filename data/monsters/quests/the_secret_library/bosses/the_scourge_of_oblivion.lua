monster("The Scourge of Oblivion", {
	description = "The Scourge Of Oblivion",
	health = 800000, experience = 75000, speed = 225,
	outfit = { look = 875, head = 79, body = 3, legs = 4, feet = 2, addons = 3 },
	race = "venom",
	corpse = 23561,
	reward_boss = true,

	boss = { number = 1642, rank = "archfoe" },

	retarget = { every = 2, chance = 25 },
	prefers = { nearest = 100 },

	says = {
		"The Scourge Of Oblivion prepares a devestating attack!",
		"The Scourge Of Oblivion activates its reflective shields!",
	},

	loot = {
		{ "platinum coin", count = 15 },
		{ "crystal coin", count = 7 },
		{ "plasmatic lightning" },
		{ "emerald bangle" },
		{ "spark sphere" },
		{ "silver token", chance = 94.8, count = 12 },
		{ "blue crystal shard", chance = 66.6, count = 3 },
		{ "green crystal shard", count = 3, chance = 62.8 },
		{ "violet crystal shard", count = 3, chance = 60.7 },
		{ "giant sapphire", chance = 45.9 },
		{ "royal star", chance = 39.3, count = 100 },
		{ "ultimate mana potion", chance = 35.9, count = 6 },
		{ "bullseye potion", chance = 33.333, count = 10 },
		{ "gold token", chance = 33.333, count = 8 },
		{ "supreme health potion", chance = 33.333, count = 6 },
		{ "huge chunk of crude iron", chance = 33.333 },
		{ "giant ruby", chance = 31 },
		{ "ultimate spirit potion", chance = 26.9, count = 20 },
		{ "small amethyst", chance = 23.8, count = 12 },
		{ "gold ingot", chance = 21 },
		{ "mastermind potion", chance = 20, count = 10 },
		{ "giant emerald", chance = 19.3 },
		{ "skull staff", chance = 18.6 },
		{ "berserk potion", chance = 18.3 },
		{ 3039, chance = 17.9 }, -- red gem
		{ "yellow gem", chance = 17.6 },
		{ "small ruby", chance = 17.6, count = 12 },
		{ "small topaz", chance = 15.9 },
		{ "small diamond", chance = 15, count = 12 },
		{ "small emerald", chance = 15, count = 12 },
		{ 23542, chance = 14.5 }, -- collar of blue plasma
		{ 23543, chance = 12.8 }, -- collar of green plasma
		{ 282, chance = 12.4 }, -- giant shimmering pearl
		{ "green gem", chance = 11 },
		{ "blue gem", chance = 10.7 },
		{ 23544, chance = 10.7 }, -- collar of red plasma
		{ "magic sulphur", chance = 7.59 },
		{ 23477, chance = 7.24 }, -- void boots
		{ "ring of the sky", chance = 7.24 },
		{ 23533, chance = 6.55 }, -- ring of red plasma
		{ "soul stone", chance = 6.21 },
		{ 23531, chance = 5.86 }, -- ring of green plasma
		{ 23529, chance = 5.86 }, -- ring of blue plasma
		{ "violet gem", chance = 5.52 },
		{ "rift bow", chance = 5.52 },
		{ "spellbook of lost souls", chance = 5.17 },
		{ "rift shield", chance = 5 },
		{ 281, chance = 5 }, -- giant shimmering pearl (green)
		{ 3341, chance = 5 }, -- arcane staff
		{ "skullcracker armor", chance = 5 },
		{ "chaos mace", chance = 5 },
		{ "cat's paw", chance = 5 },
		{ "piggy bank", chance = 5 },
		{ "mysterious remains", chance = 5 },
		{ "energy bar", chance = 5 },
		{ "rift crossbow", chance = 4.48 },
		{ "rift lance", chance = 2.67 },
		{ "abyss hammer", chance = 1.12 },
		{ "library ticket", chance = 0.5, unique = true },
		{ 8104, chance = 0.5, unique = true }, -- calamity
	},

	reflects = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 250, attack = 350 },
		{ element = "mana drain", damage = { 900, 1500 }, every = 1, chance = 7, range = 7, effect = "poff", missile = "energy" },
		{ drunk = 9, chance = 20, radius = 5, effect = "small clouds" },
		{ every = 1, chance = 9, range = 7, effect = "energy area", missile = "large rock" }, -- it only shows; the file of Canary says "strength"
		{ "energy strike", damage = { 2000, 2700 }, chance = 30, range = 1 },
		{ element = "fire", damage = { 1550, 2550 }, chance = 8, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "energy", damage = { 1075, 2405 }, chance = 15, range = 7, effect = "energy hit", missile = "energy ball" },
		{ element = "life drain", damage = { 600, 1500 }, every = 1, chance = 20, radius = 8, effect = "energy loss" },
		{ element = "life drain", damage = { 750, 1200 }, chance = 10, length = 8, effect = "purple energy" },
		{ "choking fear drown", chance = 20 },
		{ element = "death", damage = { 450, 1400 }, chance = 20, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "mana drain", damage = { 800, 2300 }, every = 1, chance = 10, radius = 8, effect = "green magic" },
		{ slows = { by = 0.8, lasts = 60 }, every = 1, chance = 12, radius = 6, effect = "poison area" },
		{ every = 1, chance = 8, radius = 5, effect = "hit area" }, -- it only shows; the file of Canary says "strength"
		{ element = "fire", damage = { 100, 700 }, every = 1, chance = 34, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "life drain", damage = { 300, 950 }, every = 1, chance = 15, length = 8, effect = "red magic" },
	},

	armor = 160, defense = 160,
	defenses = {
		{ heals = { 2000, 5000 }, every = 6, chance = 25, effect = "blue magic" },
		{ hastens = { by = 1.901, lasts = 5 }, every = 1, chance = 8, effect = "red magic" },
		{ invisible = 10, every = 1, chance = 4, effect = "blue magic" },
		{ invisible = 10, every = 1, chance = 17, effect = "blue magic" },
	},

	summons = {
		most = 8,
		{ "Charger", every = 1, chance = 15, most = 3 },
		{ "Spark of Destruction", every = 1, chance = 15, most = 5 },
	},
})
