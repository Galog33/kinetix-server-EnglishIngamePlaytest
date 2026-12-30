monster("Bullwark", {
	description = "Bullwark",
	health = 72000, experience = 22000, speed = 150,
	outfit = { look = 607 },
	corpse = 20996,
	reward_boss = true,

	boss = { number = 1060, rank = "bane" },

	retarget = { every = 2, chance = 3 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", count = 200 },
		{ "platinum coin", chance = 80, count = 5 },
		{ "great health potion", chance = 40, count = 5 },
		{ "great mana potion", chance = 40, count = 5 },
		{ "great spirit potion", chance = 40, count = 5 },
		{ "ham", chance = 35.25, count = 5 },
		{ "meat", chance = 35.25, count = 5 },
		{ "minotaur leather", chance = 26.5, count = 2 },
		{ "moohtant horn", chance = 21, count = 2 },
		{ "small diamond", chance = 17.9, count = 5 },
		{ "small emerald", chance = 16.35, count = 5 },
		{ "small ruby", chance = 15.5, count = 5 },
		{ "small sapphire", chance = 14.2, count = 5 },
		{ "mooh'tah plate", chance = 7.23 },
		{ "giant pacifier", chance = 1.92 },
		{ "moohtant cudgel", chance = 1.8 },
		{ "red piece of cloth", chance = 1.5 },
		{ "yellow gem", chance = 1.2 },
		{ "one hit wonder", chance = 0.35 },
	},

	resists = { energy = 15, earth = 100, fire = 5, ice = 15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 180, attack = 200 },
		{ element = "life drain", damage = { 200, 400 }, chance = 19, radius = 6, effect = "red magic" },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 400, 600 }, every = 2 }, chance = 9, radius = 8, effect = "ice attack" },
		{ element = "physical", damage = { 250, 400 }, chance = 8, range = 7, radius = 6, effect = "stones", missile = "large rock", aim = "target" },
		{ element = "physical", damage = { 200, 400 }, chance = 13, range = 7, radius = 4, effect = "explosion hit", missile = "whirling club", aim = "target" },
		{ "bullwark paralyze", chance = 6 },
	},

	armor = 48, defense = 66,
	defenses = {
		{ heals = { 4000, 6000 }, chance = 1, effect = "blue magic" },
		{ hastens = { by = 0.66, lasts = 7 }, chance = 11, effect = "hit area" },
		{ "bullwark summon", chance = 9 },
	},
})
