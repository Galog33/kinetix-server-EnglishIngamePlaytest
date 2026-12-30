-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Sea Captain", {
	health = 190, experience = 280, speed = 92,
	outfit = { look = 98 },
	corpse = 53102,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 2780, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "Aragonia, Goroma.",
	},

	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, count = { 10, 30 } }, -- gold coin
		{ "health potion", chance = 30.31, count = 4 },
		{ "mana potion", chance = 27.74, count = 3 },
		{ "gold tooth", chance = 20.73 },
		{ "sabre", chance = 9.28 },
		{ "sailor's burn cure", chance = 4.64 },
		{ "pirate bag", chance = 1.18 },
		{ "pirate backpack", chance = 0.99 },
		{ "rum flask", chance = 0.79 },
		{ "pirate hat", chance = 0.69 },
		{ "pirate boots", chance = 0.39 },
		{ "piggy bank", chance = 0.1 },
	},

	resists = { physical = 5, energy = -5, ice = 5, holy = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 35 } },
		{ element = "ice", damage = { 8, 25 }, chance = 18, range = 7, radius = 1, effect = "ice attack", missile = "small ice", aim = "target" },
	},

	armor = 4, defense = 5, mitigation = 0.24,
})
