-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("True Feverbloom Asura", {
	health = 8600, experience = 8600, speed = 175,
	outfit = { look = 1068, head = 62, body = 61, legs = 114, feet = 15, addons = 1 },
	race = "venom",
	corpse = 54659,

	bestiary = {
		number = 2805, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Forbidden Gardens.",
	},

	says = { "Pain and poison!", "Our lips are venomous poison!", "Bow before the beauty of thorns!" },

	loot = {
		{ 3035, chance = 86.53, count = 15 }, -- platinum coin
		{ "peacock feather fan", chance = 20.07 },
		{ "flask of demonic blood", chance = 19.12 },
		{ "golden lotus brooch", chance = 18.65 },
		{ "demonic essence", chance = 15.08 },
		{ "pyrophyte seed pod", chance = 9.43 },
		{ "seeds", chance = 7.41 },
		{ "wild flowers", chance = 6.6 },
		{ "crystal coin", chance = 5.66 },
		{ "oriental shoes", chance = 1.55 },
		{ "muck rod", chance = 1.14 },
	},

	resists = { energy = -5, earth = 15, fire = 100, ice = -10, holy = -5, death = -10 },
	absorbs = { fire = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 340, 620 }, chance = 18, range = 7, radius = 3, effect = "biting plant", missile = "poison", aim = "target" },
		{ element = "earth", damage = { 320, 580 }, chance = 14, length = 6, spread = 3, effect = "big plants" },
		{ element = "death", damage = { 300, 520 }, chance = 14, range = 7, effect = "death area", missile = "sudden death" },
		{ slows = { by = 0.5, lasts = 5 }, chance = 10, radius = 3, effect = "stun" },
	},

	armor = 90, defense = 90, mitigation = 3.45,
})
