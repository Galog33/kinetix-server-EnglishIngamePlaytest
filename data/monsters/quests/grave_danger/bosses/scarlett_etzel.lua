monster("Scarlett Etzel", {
	description = "Scarlett Etzel",
	health = 30000, experience = 20000, speed = 120,
	outfit = { look = 1201 },
	corpse = 31453,
	reward_boss = true,

	boss = { number = 1804, rank = "archfoe" },

	events = { "scarlettThink", "scarlettHealth", "grave_danger_death" },

	says = {
		"Galthen... is that you? ",
		" Where... have you been all that time? ",
		" What...? How dare you? Give me that back! ",
		" Aaaaaaah!!!",
	},

	loot = {
		{ "energy bar" },
		{ "platinum coin", chance = 87, count = 9 },
		{ "green gem", chance = 85 },
		{ "supreme health potion", chance = 53.7, count = 14 },
		{ "ultimate mana potion", chance = 48.15, count = 20 },
		{ 3039, chance = 42.5 }, -- red gem
		{ "ultimate spirit potion", chance = 34, count = 6 },
		{ "yellow gem", chance = 29.6, count = 2 },
		{ "royal star", chance = 26.6, count = 100 },
		{ 281, chance = 24 }, -- giant shimmering pearl (green)
		{ "berserk potion", chance = 20.3, count = 10 },
		{ "blue gem", chance = 18.5, count = 2 },
		{ "bullseye potion", chance = 18.5, count = 10 },
		{ 49271, chance = 18.5, count = 10 }, -- transcendence potion
		{ "magma coat", chance = 16.6 },
		{ "terra rod", chance = 1.1 },
		{ "crystal coin", chance = 9.2 },
		{ "violet gem", chance = 9 },
		{ "terra legs", chance = 8.5 },
		{ "terra hood", chance = 7.4 },
		{ "terra mantle", chance = 7.25 },
		{ "magma amulet", chance = 5.5 },
		{ "silver token", chance = 6, count = 4 },
		{ "gold ingot", chance = 5 },
		{ "terra amulet", chance = 4.8 },
		{ "giant sapphire", chance = 4.8 },
		{ "magma monocle", chance = 3.7 },
		{ "cobra club", chance = 0.7 },
		{ "cobra axe", chance = 0.6 },
		{ "cobra crossbow", chance = 0.6 },
		{ "cobra hood", chance = 0.4 },
		{ "cobra rod", chance = 0.65 },
		{ "cobra sword", chance = 0.65 },
		{ "cobra wand", chance = 0.65 },
		{ 31631, chance = 0.35 }, -- cobra amulet
		{ "cobra bo", chance = 0.6 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ "sudden death rune", damage = { 400, 600 }, chance = 16 },
		{ element = "holy", damage = { 450, 640 }, chance = 13, length = 7, effect = "holy area" },
		{ element = "earth", damage = { 480, 800 }, chance = 15, radius = 5, effect = "explosion hit" },
	},

	armor = 88, defense = 88,
})
