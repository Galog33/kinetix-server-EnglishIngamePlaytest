monster("Iks Pututu", {
	health = 1310, experience = 1390, speed = 110,
	outfit = { look = 1589 },
	corpse = 42061,

	bestiary = {
		number = 2343, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Iksupan",
	},

	prefers = { nearest = 100 },

	says = { "Attahch!" },

	loot = {
		{ "gold coin", count = 89 },
		{ "platinum coin", chance = 39.3, count = 4 },
		{ 281, chance = 7.1 }, -- giant shimmering pearl (green)
		{ "tiger eye", chance = 6.91 },
		{ "strong mana potion", chance = 6.36, count = 2 },
		{ "small sapphire", chance = 5.81, count = 3 },
		{ "spellbook of enlightenment", chance = 1.92 },
		{ "opal", chance = 1.85 },
		{ "gold-brocaded cloth", chance = 1.78 },
		{ "rotten feather", chance = 1.25 },
		{ "ritual tooth", chance = 1.14 },
		{ 50150, chance = 0.968 }, -- ring of orange plasma
		{ "gold ingot", chance = 0.96 },
		{ "stone skin amulet", chance = 0.745 },
		{ "broken iks headpiece", chance = 0.07 },
		{ "broken iks faulds", chance = 0.0262 },
		{ "broken iks sandals", chance = 0.0186 },
	},

	resists = { physical = -5, earth = 25, fire = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "fire", damage = { 80, 90 }, chance = 30, radius = 2, effect = "fire area" },
		{ element = "earth", damage = { 75, 95 }, chance = 10, length = 8, effect = "stone storm" },
		{ element = "earth", damage = { 98, 114 }, chance = 15, range = 7, radius = 1, effect = "poison area", missile = "poison", aim = "target" },
	},

	armor = 32, defense = 25, mitigation = 1.87,
	defenses = {
		{ heals = { 51, 71 }, chance = 15, effect = "blue magic" },
	},
})
