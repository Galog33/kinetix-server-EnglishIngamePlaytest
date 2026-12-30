monster("Zarabustor", {
	description = "zarabustor",
	health = 5100, experience = 8000, speed = 110,
	outfit = { look = 130, body = 77, legs = 92, feet = 97, addons = 1 },
	corpse = 18273,
	reward_boss = true,

	boss = { number = 421, rank = "nemesis" },

	distance = 4, flees_below = 900,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Killing is such a splendid diversion from my studies.",
		"Time to test my newest spells!",
		"Ah, practice time once again!",
	},

	loot = {
		{ 3031, chance = 32, count = 80 }, -- gold coin
		{ 3299, chance = 9.6 }, -- poison dagger
		{ 3324, chance = 8.33 }, -- skull staff
		{ 7368, chance = 5.5, count = 4 }, -- assassin star
		{ 3567, chance = 3.39 }, -- blue robe
		{ 3029, chance = 3.19 }, -- small sapphire
		{ 825, chance = 3.04 }, -- lightning robe
		{ 3006, chance = 2.42 }, -- ring of the sky
		{ 3360, chance = 2.24 }, -- golden armor
		{ "might ring", chance = 1.3 }, -- ASSUMED(15.40): the chance
		{ "lightning legs", chance = 0.92 }, -- ASSUMED(15.40): the chance
		{ "spellbook of mind control", chance = 0.73 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -5, energy = 100, earth = 95, fire = 100, ice = 100, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
		{ element = "fire", damage = { 0, 250 }, chance = 20, range = 7, radius = 3, effect = "fire area", missile = "burst arrow", aim = "target" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 2, missile = "fire", aim = "target" },
		{ element = "physical", damage = { 0, 250 }, chance = 25, range = 7, missile = "energy" },
		{ element = "energy", damage = { 130, 350 }, chance = 10, length = 8, effect = "big clouds" },
		{ element = "mana drain", damage = { 0, 250 }, chance = 10, range = 7 },
		{ slows = { by = 0.33, lasts = 20 }, chance = 15, range = 7, effect = "red magic" },
		{ "warlock skill reducer", chance = 5, range = 5 },
	},

	armor = 20, defense = 20,
	defenses = {
		{ heals = { 100, 225 }, chance = 20, effect = "blue magic" },
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 5,
		{ "Warlock", chance = 10, most = 2 },
		{ "Green Djinn", chance = 10, most = 3 },
	},
})
