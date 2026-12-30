monster("Grave Guard", {
	health = 720, experience = 485, speed = 100,
	outfit = { look = 234 },
	race = "undead",
	corpse = 12840,
	prey = false,

	bestiary = {
		number = 707, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Horestis Tomb.",
	},

	avoids = { "energy" },

	says = { "I'll serve in eternity!", "Death to the intruders!", "Infidels!", "Praised be the pharao!" },

	loot = {
		{ "grave flower", chance = 70 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 30 },
		{ "health potion", chance = 20 },
		{ "mana potion", chance = 20 },
		{ "scarab coin", chance = 4.166 },
		{ 6299, chance = 1.754 }, -- death ring
		{ "daramian waraxe", chance = 1.17 },
		{ "stone skin amulet", chance = 0.0765 },
	},

	resists = { energy = 30, earth = 90, fire = 100, ice = -10, holy = -10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 147 } },
		{ element = "physical", damage = 0, chance = 5, radius = 1, effect = "blue sound" },
	},

	armor = 35, defense = 20, mitigation = 1.96,
})
