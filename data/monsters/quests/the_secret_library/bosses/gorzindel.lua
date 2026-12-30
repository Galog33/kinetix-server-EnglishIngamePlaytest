monster("Gorzindel", {
	description = "Gorzindel",
	health = 300000, experience = 100000, speed = 115,
	outfit = { look = 1062, head = 94, body = 81, legs = 10, addons = 1 },
	corpse = 22495,
	reward_boss = true,

	boss = { number = 1591, rank = "archfoe" },

	retarget = { every = 2, chance = 4 },
	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", chance = 90 },
		{ "crystal coin", chance = 90, count = 8 },
		{ "small amethyst", chance = 90, count = 12 },
		{ "small diamond", chance = 90, count = 12 },
		{ "small emerald", chance = 90, count = 12 },
		{ "small ruby", chance = 90, count = 12 },
		{ "small topaz", chance = 90, count = 12 },
		{ "onyx chip", chance = 90, count = 12 },
		{ "great spirit potion", chance = 90, count = 8 },
		{ "supreme health potion", chance = 90, count = 12 },
		{ "ultimate health potion", chance = 90, count = 18 },
		{ "ultimate mana potion", chance = 90, count = 8 },
		{ "ultimate spirit potion", chance = 90, count = 12 },
		{ "berserk potion", chance = 90, count = 2 },
		{ "bullseye potion", chance = 90, count = 2 },
		{ "mastermind potion", chance = 90, count = 2 },
		{ "blue gem", chance = 32.3 },
		{ "chaos mace", chance = 30 },
		{ "crown armor", chance = 30 },
		{ "curious matter", chance = 30 },
		{ "demon horn", chance = 30 },
		{ "dreaded cleaver", chance = 30 },
		{ 281, chance = 30 }, -- giant shimmering pearl (green)
		{ "slightly rusted shield", chance = 11.76 },
		{ "violet gem", chance = 3.9 }, -- ASSUMED(15.40): the chance
		{ "gold token", chance = 1, count = 6 },
		{ "green gem", chance = 1 },
		{ "knowledgeable book", chance = 1 },
		{ "ominous book", chance = 1 },
		{ "magic sulphur", chance = 1, count = 2 },
		{ "muck rod", chance = 1 },
		{ 3039, chance = 1 }, -- red gem
		{ "silver Token", chance = 1, count = 6 },
		{ "sinister book", chance = 1 },
		{ "spellbook of warding", chance = 1 },
		{ "steel boots", chance = 1 },
		{ "stone skin amulet", chance = 1 },
		{ "wand of cosmic Energy", chance = 1 },
		{ "yellow gem", chance = 1 },
		{ "nightmare blade", chance = 0.94 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 100, attack = 100 },
		{ "melee", damage = { 600, 2800 }, chance = 15 },
		{ "melee", damage = { 800, 1300 }, every = 1, chance = 15 },
		{ "melee", damage = { 800, 1000 }, every = 1, chance = 15 },
		{ "melee", damage = { 200, 800 }, every = 1, chance = 15 },
		{ element = "death", damage = { 200, 600 }, every = 1, chance = 15, radius = 9, effect = "red magic" },
	},

	armor = 28, defense = 33,
})
