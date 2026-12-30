-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Lizard Commander", {
	health = 160, experience = 240, speed = 88,
	outfit = { look = 1930, head = 117, body = 6, legs = 11, feet = 79 },
	corpse = 53090,
	pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2785, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "Hidden Lizard Temple, east Trapwood.",
	},

	avoids = { "fire" },

	says = { "Way to zzlow!", "Thizz is our temple!" },

	loot = {
		{ 3031, chance = 75.68, count = { 10, 25 } }, -- gold coin
		{ "dragon necklace", chance = 51.99 },
		{ "health potion", chance = 31.03, count = 4 },
		{ "mana potion", chance = 28.51, count = 3 },
		{ "lizard tail", chance = 17.61 },
		{ "scale armor", chance = 6.92 },
		{ "small emerald", chance = 4.4 },
		{ "lizard scale", chance = 0.84 },
		{ "lizard leather", chance = 0.42 },
	},

	resists = { earth = 15, fire = -10, ice = -5, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "earth", damage = { 8, 25 }, chance = 18, radius = 2, effect = "poison area" },
	},

	armor = 4, defense = 5, mitigation = 0.24,
})
