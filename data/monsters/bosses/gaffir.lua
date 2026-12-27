monster("Gaffir", {
	description = "Gaffir",
	health = 48500, experience = 25000, speed = 95,
	outfit = { look = 1217, head = 16, body = 74, legs = 94, feet = 50 },
	corpse = 31307,
	reward_boss = true,

	boss = { number = 1778, rank = "bane" },

	events = { "UglyMonsterSpawn", "UglyMonsterCleanup", "grave_danger_death" },

	loot = {
		{ "platinum coin", count = 17 },
		{ "small amethyst", chance = 33.5, count = 2 },
		{ "small ruby", chance = 33.5, count = 2 },
		{ "small sapphire", chance = 33.5 },
		{ "small topaz", chance = 33.5 },
		{ "small diamond", chance = 33.5 },
		{ "great spirit potion", chance = 26.4 },
		{ "terra rod", chance = 24, count = 3 },
		{ "springsprout rod", chance = 21 },
		{ "blue crystal shard", chance = 21 },
		{ "blue gem", chance = 21 },
		{ "cobra crest", chance = 12.56 },
		{ "violet crystal shard", chance = 14.8 },
		{ 281, chance = 14.52 }, -- giant shimmering pearl (green)
		{ "gold ingot", chance = 14.5 },
		{ "spellbook of warding", chance = 6.5 },
		{ 3098, chance = 5.4 }, -- ring of healing
		{ "terra hood", chance = 1.6 },
		{ "amulet of loss", chance = 3.4 },
		{ "wand of everblazing", chance = 2.9 },
		{ "cobra wand", chance = 0.1 },
		{ "cobra axe", chance = 0.1 },
		{ "cobra rod", chance = 0.1 },
		{ "cobra crest", chance = 0.1 },
	},

	resists = { physical = 20, earth = 100, fire = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "physical", damage = { 450, 650 }, chance = 8, radius = 3, effect = "groundshaker" },
		{ element = "earth", damage = { 400, 580 }, chance = 10, length = 5, effect = "explosion hit" },
		{ element = "fire", damage = { 500, 750 }, every = 3, chance = 14, missile = "fire" },
		{ element = "earth", damage = { 500, 620 }, chance = 16, radius = 4, effect = "green rings", missile = "earth", aim = "target" },
		{ element = "earth", damage = { 320, 500 }, every = 3, chance = 12, radius = 2, effect = "green rings" },
	},

	armor = 83, defense = 83,

	summons = {
		most = 1,
		{ "Black Cobra", chance = 10 },
	},
})
