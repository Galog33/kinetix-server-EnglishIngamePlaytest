monster("Lizard Legionnaire", {
	health = 1400, experience = 1100, speed = 133,
	outfit = { look = 338 },
	corpse = 10359,
	pushes_creatures = false,

	bestiary = {
		number = 624, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Zzaion, Zao Palace and its antechambers, Muggy Plains, Zao Orc Land (in fort), Corruption Hole, Razachai, Temple of Equilibrium, Northern Zao Plantations.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 10,
	avoids = { "energy" },

	says = { "Tssss!" },

	loot = {
		{ "gold coin", chance = 54, count = 65 },
		{ "gold coin", chance = 44, count = 100 },
		{ "broken halberd", chance = 14.94 },
		{ "strong health potion", chance = 3.88 },
		{ "bunch of ripe rice", chance = 1.95 },
		{ "legionnaire flags", chance = 1.94 },
		{ "small diamond", chance = 1.001, count = 2 },
		{ "lizard scale", chance = 0.98 },
		{ "lizard leather", chance = 0.97 },
		{ "zaoan halberd", chance = 0.96 },
		{ "drakinata", chance = 0.71 },
		{ "red lantern", chance = 0.53 },
		{ "zaoan shoes", chance = 0.46 },
		{ "zaoan armor", chance = 0.07 },
		{ "lizard trophy", chance = 0.02 },
	},

	resists = { earth = 100, fire = 45, ice = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 180 } },
		{ element = "physical", damage = { 0, 200 }, chance = 40, range = 7, missile = "spear" },
	},

	armor = 30, defense = 25, mitigation = 1.69,
})
