-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Raubritter Chastener", {
	health = 10000, experience = 9500, speed = 150,
	outfit = { look = 1902, head = 94, body = 19, legs = 21, feet = 78 },
	corpse = 52692,

	bestiary = {
		number = 2752, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Isle of Ada.",
	},

	says = { "Purification! Sal... vation! Deliver...", "Bow... to the master...", "You... will be cleansed." },

	loot = {
		{ 3035, count = { 4, 10 } }, -- platinum coin
		{ "small amethyst", chance = 10 },
		{ "small ruby", chance = 7.72 },
		{ 3039, chance = 5.18 }, -- red gem
		{ "magma monocle", chance = 4.03 },
		{ "wand of cosmic energy", chance = 2.52 },
		{ "stag parchment", chance = 2.07 },
		{ "silver poniard", chance = 1.94 },
		{ "wand of starstorm", chance = 1.43 },
		{ "wooden spellbook", chance = 1.01 },
		{ "violet gem", chance = 0.96 },
		{ "lightning robe", chance = 0.94 },
		{ 23531, chance = 0.56 }, -- ring of green plasma
		{ "shockwave amulet", chance = 0.54 },
		{ "magma amulet", chance = 0.48 },
		{ "bottle of raubritter lager", chance = 0.1 },
		{ "crystal coin", chance = 0.01, count = { 51, 149 } },
	},

	resists = { physical = -20, energy = 15, earth = -12, fire = -6, ice = 25, holy = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "holy", damage = { 400, 800 }, chance = 18, range = 7, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "energy", damage = { 400, 750 }, chance = 14, length = 5, spread = 3, effect = "energy area" },
		{ element = "holy", damage = { 500, 1000 }, chance = 10, radius = 3, effect = "holy area" },
	},

	armor = 80, defense = 80, mitigation = 3.68,
	defenses = {
		{ heals = { 250, 500 }, chance = 10, effect = "blue magic" },
	},
})
