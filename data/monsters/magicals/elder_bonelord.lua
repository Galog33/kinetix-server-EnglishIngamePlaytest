monster("Elder Bonelord", {
	health = 500, experience = 280, speed = 85,
	outfit = { look = 108 },
	corpse = 6037,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 108, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Hellgate, near the Hellgate Library, Deeper Banuta, behind piano in Cult Cave to the northeast of Liberty Bay, Vandura Bonelord Cave, Goroma, Helheim, underground of Fenrock (on the way to Beregar), Vengoth.",
	},

	distance = 4,
	avoids = { "fire", "energy" },

	says = { "Inferior creatures, bow before my power!", "Let me take a look at you!", "659978 54764!", "653768764!" },

	loot = {
		{ "gold coin", chance = 99.29, count = 86 },
		{ "elder bonelord tentacle", chance = 20.04 },
		{ "small flask of eyedrops", chance = 9.72 },
		{ "sniper arrow", chance = 8.78, count = 5 },
		{ "two handed sword", chance = 2.98 },
		{ "steel shield", chance = 2.04 },
		{ 3059, chance = 1.03 }, -- spellbook
		{ "strong mana potion", chance = 0.83 },
		{ "giant eye", chance = 0.46 },
		{ "bonelord shield", chance = 0.09 },
		{ "bonelord helmet", chance = 0.09 },
		{ "bonelord eye", chance = 1.92 },
	},

	resists = { energy = 20, earth = 100, fire = -10, ["life drain"] = 100, ice = 30, death = 30 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 55 } },
		{ element = "energy", damage = { 45, 60 }, chance = 5, range = 7, missile = "energy" },
		{ element = "fire", damage = { 40, 80 }, chance = 5, range = 7, missile = "fire" },
		{ element = "death", damage = { 45, 90 }, chance = 10, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "earth", damage = { 20, 40 }, chance = 10, range = 7, missile = "poison" },
		{ element = "life drain", damage = { 45, 85 }, chance = 5, range = 7, effect = "red magic" },
		{ element = "mana drain", damage = { 0, 40 }, chance = 5, range = 7 },
		{ slows = { by = 0.6, lasts = 20 }, chance = 10, range = 7, effect = "red magic" },
	},

	armor = 13, defense = 13, mitigation = 0.67,

	summons = {
		most = 6,
		{ "Gazer", chance = 10 },
		{ "Crypt Shambler", chance = 15 },
	},
})
