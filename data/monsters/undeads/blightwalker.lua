monster("Blightwalker", {
	health = 8100, experience = 6400, speed = 175,
	outfit = { look = 246 },
	race = "undead",
	corpse = 6353,

	bestiary = {
		number = 298, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Pits of Inferno, Edron (In the Vats during The Inquisition Quest), Roshamuul Prison, Grounds of Undeath.",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	flees_below = 800,
	avoids = { "energy" },

	says = { "I can see you decaying!", "Let me taste your mortality!", "Your lifeforce is waning!" },

	loot = {
		{ "gold coin", count = 197 },
		{ "platinum coin", count = 5 },
		{ "bunch of wheat", chance = 50 },
		{ "great mana potion", chance = 31.36, count = 3 },
		{ "demonic essence", chance = 28 },
		{ "blank rune", chance = 26.25, count = 2 },
		{ "soul orb", chance = 23.72 },
		{ "bundle of cursed straw", chance = 15 },
		{ "ultimate health potion", chance = 14.72, count = 2 },
		{ "hailstorm rod", chance = 10 },
		{ "assassin star", chance = 7.5, count = 10 },
		{ "gold ingot", chance = 5.27 },
		{ 281, chance = 4.45 }, -- giant shimmering pearl (green)
		{ "seeds", chance = 4.3 },
		{ "scythe", chance = 3 },
		{ "terra legs", chance = 2.5 },
		{ "garlic necklace", chance = 2.05 },
		{ "skull staff", chance = 2.01 },
		{ "gold ring", chance = 1.87 },
		{ 6299, chance = 1.41 }, -- death ring
		{ "terra mantle", chance = 1.05 },
		{ "stone skin amulet", chance = 0.313 },
		{ "amulet of loss", chance = 0.12 },
		{ "golden sickle", chance = 0.119 },
	},

	resists = { physical = -10, energy = 20, earth = 100, fire = 50, ice = 15, holy = -30, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 490 } },
		{ element = "earth", damage = { 220, 405 }, chance = 20, range = 7, radius = 1, missile = "poison", aim = "target" },
		{ element = "life drain", damage = { 65, 135 }, chance = 15, radius = 4, effect = "green magic" },
		{ "blightwalker curse", chance = 15 },
		{ slows = { by = 0.3, lasts = 15 }, chance = 10, range = 7, missile = "poison" },
	},

	armor = 63, defense = 50, mitigation = 1.87,
})
