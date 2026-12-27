monster("Frost Dragon Hatchling", {
	health = 800, experience = 745, speed = 86,
	outfit = { look = 283 },
	race = "undead",
	corpse = 909,
	illusionable = true,

	bestiary = {
		number = 402, class = "dragon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Okolnir, Factory Quarter (Yalahar), Dragonblaze Peaks, Ice Witch Temple, Frost Dragon Tunnel, Chyllfroest.",
	},

	flees_below = 80,
	avoids = { "energy" },

	says = { "Rooawwrr", "Fchu?" },

	loot = {
		{ "gold coin", chance = 91.43, count = 47 },
		{ "dragon ham", chance = 82.86 },
		{ "frosty heart", chance = 8.57 },
		{ "health potion", chance = 0.51 },
		{ "spellbook of enlightenment", chance = 0.43 },
	},

	resists = { energy = -5, earth = 100, fire = 100, ["life drain"] = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 } },
		{ element = "ice", damage = { 60, 110 }, chance = 10, length = 5, spread = 2, effect = "ice attack" },
		{ element = "ice", damage = { 60, 110 }, chance = 15, radius = 4, effect = "ice area", aim = "target" },
		{ slows = { by = 0.6, lasts = 12 }, chance = 15, radius = 4, effect = "ice area", missile = "ice", aim = "target" },
	},

	armor = 32, defense = 15, mitigation = 1.04,
	defenses = {
		{ heals = { 45, 50 }, chance = 15, effect = "blue magic" },
	},
})
