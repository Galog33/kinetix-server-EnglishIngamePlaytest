monster("Iks Pututu", {
	health = 1310, experience = 980, speed = 110,
	outfit = { look = 1589 },
	corpse = 42061,

	bestiary = {
		number = 2343, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Iksupan",
	},

	prefers = { nearest = 100 },

	says = { "Attahch!" },

	loot = {
		{ "gold coin", count = 89 },
		{ "platinum coin", count = 3 },
		{ 281, chance = 7.1 }, -- giant shimmering pearl (green)
		{ "tiger eye", chance = 6.91 },
		{ "strong mana potion", chance = 6.36, count = 2 },
		{ "small sapphire", chance = 5.81, count = 3 },
		{ "spellbook of enlightenment", chance = 1.92 },
		{ "opal", chance = 1.85 },
		{ "gold-brocaded cloth", chance = 1.78 },
		{ "gold ingot", chance = 0.96 },
		{ "broken iks headpiece", chance = 0.07 },
	},

	resists = { physical = -5, earth = 25, fire = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "fire", damage = { 80, 90 }, chance = 30, radius = 2, effect = "fire area" },
		{ element = "earth", damage = { 75, 95 }, chance = 10, length = 8, effect = "stone storm" },
		{ element = "earth", damage = { 98, 114 }, chance = 15, range = 7, radius = 1, effect = "poison area", missile = "poison", aim = "target" },
	},

	armor = 32, defense = 25, mitigation = 1.18,
	defenses = {
		{ heals = { 51, 71 }, chance = 15, effect = "blue magic" },
	},
})
