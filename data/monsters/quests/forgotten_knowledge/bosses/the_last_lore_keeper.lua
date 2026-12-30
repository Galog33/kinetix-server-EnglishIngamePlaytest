monster("The Last Lore Keeper", {
	description = "the last lore keeper",
	health = 750000, experience = 45000, speed = 225,
	outfit = { look = 939, addons = 3 },
	race = "undead",
	reward_boss = true,

	boss = { number = 1304, rank = "nemesis" },

	retarget = { every = 2, chance = 8 },
	flees_below = 340,

	loot = {
		{ 3031, chance = 100, count = 200 }, -- gold coin
		{ 9632, chance = 100 }, -- ancient stone
		{ 22193, chance = 100 }, -- onyx chip
		{ 3035, chance = 99.6, count = 35 }, -- platinum coin
		{ 22721, chance = 99.6, count = 3 }, -- gold token
		{ 5880, chance = 99.6, count = 2 }, -- iron ore
		{ 5887, chance = 99.6 }, -- piece of royal steel
		{ 22516, chance = 99.6, count = 4 }, -- silver token
		{ 16119, chance = 73, count = 3 }, -- blue crystal shard
		{ 238, chance = 70, count = 10 }, -- great mana potion
		{ 16120, chance = 67.3, count = 3 }, -- violet crystal shard
		{ "green crystal shard", chance = 65.5, count = { 3, 3 } },
		{ 7643, chance = 54.8, count = 5 }, -- ultimate health potion
		{ 7642, chance = 53.4, count = 10 }, -- great spirit potion
		{ 3039, chance = 27.8 }, -- red gem
		{ 3029, chance = 27.4, count = 20 }, -- small sapphire
		{ 3037, chance = 25.6 }, -- yellow gem
		{ 3032, chance = 21.4, count = 20 }, -- small emerald
		{ 9058, chance = 19.9, count = 2 }, -- gold ingot
		{ "blue gem", chance = 18.9 },
		{ 22194, chance = 17.4, count = 2 }, -- opal
		{ 9057, chance = 17.1, count = 20 }, -- small topaz
		{ 9660, chance = 16.7 }, -- mystical hourglass
		{ 281, chance = 16 }, -- giant shimmering pearl (green)
		{ 5909, chance = 14.9, count = 4 }, -- white piece of cloth
		{ 3033, chance = 14.7, count = 20 }, -- small amethyst
		{ 5904, chance = 14.6 }, -- magic sulphur
		{ 7437, chance = 14 }, -- sapphire hammer
		{ 3030, chance = 13.9, count = 20 }, -- small ruby
		{ 3038, chance = 12.8, count = 2 }, -- green gem
		{ 23533, chance = 12.1 }, -- ring of red plasma
		{ 3036, chance = 10.7 }, -- violet gem
		{ 3324, chance = 8.3 }, -- skull staff
		{ 5891, chance = 7.692 }, -- enchanted chicken wing
		{ 23375, chance = 3, count = 5 }, -- supreme health potion
		{ 8076, chance = 2.5 }, -- spellscroll of prophecies
		{ "heavy mace", chance = 2.31 },
		{ "bonelord helmet", chance = 2.31 },
		{ 3360, chance = 1 }, -- golden armor
		{ 3418, chance = 0.9 }, -- bonelord shield
		{ 5809, chance = 0.82 }, -- soul stone
		{ 24972, chance = 0.8 }, -- key to knowledge
		{ 8029, chance = 0.7 }, -- silkweaver bow
		{ 16160, chance = 0.62 }, -- crystalline sword
		{ 24971, chance = 0.5 }, -- forbidden tome
		{ 20079, chance = 0.4 }, -- crude umbral hammer
		{ 20080, chance = 0.4 }, -- umbral hammer
		{ 24954, chance = 0.4 }, -- part of a rune
		{ 7418, chance = 0.38 }, -- nightmare blade
		{ 8051, chance = 0.2 }, -- voltage armor
		{ 7450, chance = 0.15, unique = true }, -- hammer of prophecy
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
