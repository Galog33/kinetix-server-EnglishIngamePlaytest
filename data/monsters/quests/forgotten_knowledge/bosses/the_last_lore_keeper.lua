monster("The Last Lore Keeper", {
	description = "the last lore keeper",
	health = 750000, experience = 45000, speed = 225,
	outfit = { look = 939 },
	race = "undead",
	reward_boss = true,

	boss = { number = 1304, rank = "nemesis" },

	retarget = { every = 2, chance = 8 },
	flees_below = 340,
	events = { "ForgottenKnowledgeBossDeath" },

	loot = {
		{ 16119, chance = 3, count = 3 }, -- blue crystal shard
		{ 3031, chance = 50.32, count = 200 }, -- gold coin
		{ 3035, chance = 50.32, count = 35 }, -- platinum coin
		{ 22721, chance = 3, count = 3 }, -- gold token
		{ 5909, chance = 3, count = 4 }, -- white piece of cloth
		{ 16120, chance = 3, count = 3 }, -- violet crystal shard
		{ 281, chance = 0.5 }, -- giant shimmering pearl (green)
		{ 3037, chance = 1 }, -- yellow gem
		{ 3032, chance = 3, count = 20 }, -- small emerald
		{ 7450, chance = 0.15, unique = true }, -- hammer of prophecy
		{ 5880, chance = 3, count = 2 }, -- iron ore
		{ 9632, chance = 1 }, -- ancient stone
		{ 3360, chance = 1 }, -- golden armor
		{ 7642, chance = 3, count = 10 }, -- great spirit potion
		{ 20079, chance = 0.4 }, -- crude umbral hammer
		{ 22193, chance = 3 }, -- onyx chip
		{ 9660, chance = 1 }, -- mystical hourglass
		{ 5887, chance = 1 }, -- piece of royal steel
		{ 23533, chance = 3 }, -- ring of red plasma
		{ 7643, chance = 3, count = 5 }, -- ultimate health potion
		{ 22516, chance = 10, count = 4 }, -- silver token
		{ 238, chance = 70, count = 10 }, -- great mana potion
		{ 3029, chance = 0.25, count = 20 }, -- small sapphire
		{ 3039, chance = 9.3 }, -- red gem
		{ 9058, chance = 7.692, count = 2 }, -- gold ingot
		{ 22194, chance = 2.2, count = 2 }, -- opal
		{ 3038, chance = 12.8, count = 2 }, -- green gem
		{ 9057, chance = 2.68, count = 20 }, -- small topaz
		{ 3030, chance = 2.03, count = 20 }, -- small ruby
		{ 5904, chance = 3 }, -- magic sulphur
		{ 3033, chance = 14.7, count = 20 }, -- small amethyst
		{ 5891, chance = 7.692 }, -- enchanted chicken wing
		{ 3324, chance = 8.3 }, -- skull staff
		{ 3036, chance = 2.34 }, -- violet gem
		{ 7437, chance = 14 }, -- sapphire hammer
		{ 8029, chance = 0.7 }, -- silkweaver bow
		{ 8051, chance = 0.2 }, -- voltage armor
		{ 3418, chance = 0.9 }, -- bonelord shield
		{ 8076, chance = 2.5 }, -- spellscroll of prophecies
		{ 7418, chance = 0.38 }, -- nightmare blade
		{ 16160, chance = 0.62 }, -- crystalline sword
		{ 5809, chance = 0.82 }, -- soul stone
		{ 24971, chance = 0.5 }, -- forbidden tome
		{ 24972, chance = 0.8 }, -- key to knowledge
		{ 20080, chance = 0.4 }, -- umbral hammer
		{ 24954, chance = 0.4 }, -- part of a rune
		{ 23375, chance = 3, count = 5 }, -- supreme health potion
	},

	resists = { physical = 20, energy = 20, earth = 20, fire = 20, ice = 20, holy = 20, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 140, attack = 80 },
		{ element = "physical", damage = { 650, 900 }, chance = 7, length = 8, effect = "explosion" },
		{ element = "life drain", damage = { 850, 2260 }, chance = 20, length = 10, effect = "red magic" },
		{ element = "life drain", damage = { 640, 800 }, chance = 20, radius = 5, effect = "small clouds" },
		{ element = "energy", damage = { 420, 954 }, chance = 20, length = 8, effect = "purple energy" },
		{ element = "earth", damage = { 640, 800 }, chance = 20, radius = 5, effect = "stones", aim = "target" },
		{ "medusa paralyze", chance = 20 },
	},

	armor = 50, defense = 50,
	defenses = {
		{ heals = { 1500, 3000 }, chance = 25, effect = "green magic" },
	},

	summons = {
		most = 6,
		{ "sword of vengeance", chance = 50 },
	},
})
