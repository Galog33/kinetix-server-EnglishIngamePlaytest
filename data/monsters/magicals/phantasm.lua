monster("Phantasm", {
	description = "a Phantasm",
	health = 3950, experience = 4400, speed = 170,
	outfit = { look = 241 },
	race = "undead",
	corpse = 6343,
	light = { level = 3, color = 203 },

	bestiary = {
		number = 292, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Pits of Inferno, The Inquisition Quest, Deeper Banuta.",
	},

	prefers = { nearest = 100 },
	flees_below = 350,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Oh my, you forgot to put your pants on!",
		"Weeheeheeheehee!",
		"Its nothing but a dream.",
		"Dream a little dream with me!",
		"Give in.",
	},

	loot = {
		{ "small ruby", chance = 12.16, count = 3 },
		{ "gold coin", chance = 30, count = 100 },
		{ "gold coin", chance = 30, count = 100 },
		{ "gold coin", chance = 28, count = 33 },
		{ "small emerald", chance = 10.19, count = 3 },
		{ "small amethyst", chance = 14.57, count = 3 },
		{ "platinum coin", chance = 87.73, count = 4 },
		{ 3049, chance = 0.55 }, -- stealth ring
		{ "blank rune", chance = 22.5, count = 2 },
		{ "crown armor", chance = 0.66 },
		{ "shadow herb", chance = 26.93, count = 2 },
		{ 6299, chance = 0.33 }, -- death ring
		{ "demonic essence", chance = 16.32 },
		{ "abyss hammer", chance = 0.11 },
		{ "shadow sceptre", chance = 0.55 },
		{ "great mana potion", chance = 32.75, count = 2 },
		{ "ultimate health potion", chance = 14.68 },
		{ "small topaz", chance = 12.81, count = 3 },
	},

	resists = { physical = 100, energy = -10, earth = 20, fire = -10, ["life drain"] = 100, ice = 20, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 475 } },
		{ element = "death", damage = { 250, 610 }, chance = 10, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "mana drain", damage = { 5, 80 }, chance = 20, radius = 3, effect = "yellow rings" },
		{ "phantasm drown", chance = 15 },
		{ drunk = 6, chance = 15, radius = 5, effect = "red magic" },
	},

	armor = 80, mitigation = 1.1,
	defenses = {
		{ heals = { 228, 449 }, chance = 30, effect = "blue magic" },
		{ hastens = { by = 0.5, lasts = 6 }, chance = 10, effect = "red magic" },
		{ invisible = 10, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Phantasm Summon", chance = 35 },
	},
})
