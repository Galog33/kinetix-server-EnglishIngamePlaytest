monster("Shark", {
	health = 1200, experience = 700, speed = 145,
	outfit = { look = 453 },
	corpse = 13860,
	illusionable = true, pushes_items = false,

	bestiary = {
		number = 782, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Fiehonja, Seacrest Grounds, Krailos Steppe underwater cave.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy" },

	says = { "Rarr chomp chomp!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 41, count = 38 },
		{ 3578, chance = 25.43, count = 4 }, -- fish
		{ "deepling scales", chance = 9.62 },
		{ "eye of a deepling", chance = 1.2 },
		{ "small sapphire", chance = 1.09 },
		{ 281, chance = 0.39 }, -- giant shimmering pearl (green)
		{ "fish fin", chance = 0.161 },
	},

	resists = { physical = 5, energy = -5, earth = 20, fire = 55, drown = 100, ice = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 175 }, effect = "blood" },
	},

	armor = 32, defense = 15, mitigation = 0.43,
})
