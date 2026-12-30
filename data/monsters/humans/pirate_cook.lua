-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Pirate Cook", {
	health = 90, experience = 105, speed = 70,
	outfit = { look = 96 },
	corpse = 53101,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2778, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Aragonia, Goroma.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "Munch munch...", "Ooooops!", "YUMMYYY!", "DELICIOUS!" },

	loot = {
		{ 3031, chance = 69.54, count = 14 }, -- gold coin
		{ "health potion", chance = 23.94 },
		{ "gold tooth", chance = 8.17 },
		{ "light shovel", chance = 1.65 },
		{ "pirate knee breeches", chance = 1 },
		{ "rum flask", chance = 0.96 },
		{ "hook", chance = 0.19 },
		{ "eye patch", chance = 0.07 },
		{ "peg leg", chance = 0.07 },
	},

	resists = { earth = -5, ice = 5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "ice", damage = { 5, 20 }, chance = 15, range = 5, effect = "water splash", missile = "snowball" },
	},

	armor = 0, defense = 5, mitigation = 0.2,
})
