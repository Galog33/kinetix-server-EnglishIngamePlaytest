monster("Annihilon", {
	description = "Annihilon",
	health = 46500, experience = 15000, speed = 66,
	outfit = { look = 12, head = 3, body = 9, legs = 77, feet = 77 },
	race = "fire",
	corpse = 6068,

	boss = { number = 418, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	steady = 85,
	events = { "InquisitionBossDeath" },

	says = { "Flee as long as you can!", "Annihilon's might will crush you all!", "I am coming for you!" },

	loot = {
		{ "emerald bangle", chance = 20 },
		{ "gold coin", count = 100 },
		{ "platinum coin", chance = 16.666, count = 30 },
		{ "violet gem", chance = 16.666 },
		{ "yellow gem", chance = 20 },
		{ "green gem", chance = 12.5 },
		{ 3039, chance = 20 }, -- red gem
		{ "blue gem", chance = 20 },
		{ "halberd", chance = 20 },
		{ "guardian halberd", chance = 20 },
		{ "heavy mace", chance = 25 },
		{ "mastermind shield", chance = 4.166 },
		{ "guardian shield", chance = 7.692 },
		{ "crown shield", chance = 11.111 },
		{ "demon shield", chance = 4.166 },
		{ "tower shield", chance = 9.09 },
		{ "power bolt", chance = 16.666, count = 94 },
		{ "soul orb", chance = 20, count = 5 },
		{ "demon horn", chance = 12.5, count = 2 },
		{ "infernal bolt", chance = 20, count = 46 },
		{ "viper star", chance = 16.666, count = 70 },
		{ "assassin star", chance = 16.666, count = 50 },
		{ "diamond sceptre", chance = 7.142 },
		{ "onyx flail", chance = 14.285 },
		{ "demonbone", chance = 1.234 },
		{ "berserk potion", chance = 16.666 },
		{ "mastermind potion", chance = 14.285 },
		{ "great mana potion", chance = 11.111 },
		{ "great health potion", chance = 14.285 },
		{ 281, chance = 33.333, count = 2 }, -- giant shimmering pearl (green)
		{ "flaming arrow", chance = 20, count = 46 },
		{ "great spirit potion", chance = 14.285 },
		{ "ultimate health potion", chance = 14.285 },
		{ "lavos armor", chance = 1.851 },
		{ "paladin armor", chance = 10 },
		{ "obsidian truncheon", chance = 1.234 },
		{ 8894, chance = 1.234 }, -- heavily rusted armor
		{ 8896, chance = 50 }, -- slightly rusted armor
		{ "gold ingot", chance = 20 },
	},

	resists = { energy = 95, ice = 20, holy = -5, death = 95 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1707 } },
		{ element = "death", damage = { 0, 600 }, every = 1, chance = 11, length = 8, spread = 3, effect = "death area" },
		{ element = "death", damage = { 200, 700 }, chance = 15, radius = 4, effect = "ice area" },
		{ element = "physical", damage = { 50, 255 }, every = 3, chance = 18, radius = 5, effect = "groundshaker", aim = "target" },
		{ element = "fire", damage = { 50, 600 }, chance = 15, radius = 6, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 60, defense = 55,
	defenses = {
		{ heals = { 400, 900 }, every = 1, chance = 14, effect = "green magic" },
		{ hastens = { by = 0.5, lasts = 7 }, every = 1, chance = 4, effect = "blue magic" },
	},
})
