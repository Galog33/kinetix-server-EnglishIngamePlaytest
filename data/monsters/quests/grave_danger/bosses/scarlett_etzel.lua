monster("Scarlett Etzel", {
	description = "Scarlett Etzel",
	health = 30000, experience = 20000, speed = 120,
	outfit = { look = 1201, addons = 1 },
	corpse = 31453,
	reward_boss = true,

	boss = { number = 1804, rank = "archfoe" },


	says = {
		"Galthen... is that you? ",
		" Where... have you been all that time? ",
		" What...? How dare you? Give me that back! ",
		" Aaaaaaah!!!",
	},

	loot = {
		{ "energy bar" },
		{ "platinum coin", chance = 87, count = 9 },
		{ "green gem", chance = 85, count = 3 },
		{ "supreme health potion", chance = 53.7, count = 31 },
		{ "ultimate mana potion", chance = 48.15, count = 30 },
		{ 3039, chance = 42.5, count = 2 }, -- red gem
		{ "ultimate spirit potion", chance = 34, count = 11 },
		{ "yellow gem", chance = 29.6, count = 2 },
		{ "royal star", chance = 26.6, count = { 142, 142 } },
		{ "berserk potion", chance = 20.3, count = 19 },
		{ "mastermind potion", chance = 19, count = 19 },
		{ "blue gem", chance = 18.5, count = 2 },
		{ "bullseye potion", chance = 18.5, count = 18 },
		{ "magma coat", chance = 16.6 },
		{ 281, chance = 15 }, -- giant shimmering pearl (green)
		{ "gold ingot", chance = 13.8 },
		{ "terra rod", chance = 12.2 },
		{ "magma monocle", chance = 11.9 },
		{ "magma amulet", chance = 10.9 },
		{ "silver token", chance = 9.9, count = 6 },
		{ "crystal coin", chance = 9.2 },
		{ "violet gem", chance = 9, count = 2 },
		{ "terra legs", chance = 8.5 },
		{ "terra hood", chance = 7.4 },
		{ "terra mantle", chance = 7.25 },
		{ "terra amulet", chance = 4.8 },
		{ "giant sapphire", chance = 4.8 },
		{ "giant ruby", chance = 4.73 },
		{ 49271, chance = 1.43, count = 10 }, -- transcendence potion
		{ "cobra club", chance = 0.7 },
		{ "cobra rod", chance = 0.65 },
		{ "cobra sword", chance = 0.65 },
		{ "cobra wand", chance = 0.65 },
		{ "cobra axe", chance = 0.6 },
		{ "cobra crossbow", chance = 0.6 },
		{ "cobra bo", chance = 0.6 },
		{ "cobra hood", chance = 0.4 },
		{ 31631, chance = 0.35 }, -- cobra amulet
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
