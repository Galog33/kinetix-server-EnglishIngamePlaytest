-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Ragged Rabid Wolf", {
	health = 120, experience = 126, speed = 105,
	outfit = { look = 1684 },
	corpse = 44187,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2418, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Thais Wolf Den.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "*RRRROAAARRR!!!*", "*GRRRRR!!*", "*AOOOOOUUUH!*" },

	loot = {
		{ 3447, chance = 76.28, count = 9 }, -- arrow
		{ 3582, chance = 60.21 }, -- ham
		{ 3031, chance = 59.26 }, -- gold coin
		{ "meat", chance = 39.47 },
		{ "small health potion", chance = 19.47 },
		{ "health potion", chance = 10.53 },
		{ "mana potion", chance = 10.32 },
		{ 3012, chance = 8.83 }, -- wolf tooth chain
		{ "wolf paw", chance = 8.09 },
	},

	resists = { fire = -10, ice = -10 },

	attacks = {
		{ "melee", damage = { 0, 50 } },
	},

	armor = 3, defense = 5, mitigation = 0.12,
})
