monster("Iks Ahpututu", {
	health = 1630, experience = 1700, speed = 110,
	outfit = { look = 1590 },
	corpse = 42065,

	bestiary = {
		number = 2349, class = "undead", kills = { 1, 2, 5 }, points = 50, stars = 3,
		places = "Iksupan",
	},

	prefers = { nearest = 100 },

	loot = {
		{ "gold coin", chance = 1000, count = 477 },
		{ 281, chance = 7.1 }, -- giant shimmering pearl (green)
		{ "tiger Eye", chance = 7.1 },
		{ "strong mana potion", chance = 6.38, count = 4 },
		{ "small sapphire", chance = 4.37, count = 5 },
		{ "daedal chisel", chance = 2.91 },
		{ "opal", chance = 1.64, count = 2 },
		{ "ritual tooth", chance = 1.46 },
		{ "spellbook of enlightenment", chance = 1.09 },
		{ "gold ingot", chance = 0.73 },
		{ "rotten feather", chance = 0.73 },
		{ "broken iks faulds", chance = 0.36 },
		{ "gold-brocaded cloth", chance = 0.36 },
	},

	resists = { physical = -5, earth = 25, fire = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 235 } },
		{ element = "ice", damage = { 120, 250 }, chance = 20, range = 7, effect = "ice attack", missile = "ice" },
	},

	armor = 34, defense = 35, mitigation = 1.26,
})
