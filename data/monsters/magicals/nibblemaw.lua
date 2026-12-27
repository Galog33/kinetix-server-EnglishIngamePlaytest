monster("Nibblemaw", {
	health = 2900, experience = 2700, speed = 118,
	outfit = { look = 1737, legs = 94 },
	race = "candy",
	corpse = 48259,

	bestiary = {
		number = 2531, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Chocolate Mines.",
	},

	avoids = { "energy" },

	says = { "*chomp* Mmmoh! *chomp*", "Mwaaahgod! Overmwaaaaah", "*gurgle*", "Mmmwahmwahmwhah, mwaaah!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", chance = 75, count = 6 },
		{ 3037, chance = 6 }, -- yellow gem
		{ 48255, chance = 1.09 }, -- lime tart
		{ 48250, chance = 0.94, count = 64 }, -- dark chocolate coin
		{ 48116, chance = 4.59, count = 2 }, -- gummy rotworm
		{ 3593, chance = 1.55 }, -- melon
		{ 8012, chance = 1.24, count = 2 }, -- raspberry
		{ "assassin dagger", chance = 0.4 },
		{ "red crystal fragment", chance = 3.4 },
		{ "frazzle tongue", chance = 10.43 },
		{ "frazzle skin", chance = 7.7 },
	},

	resists = { physical = 10, energy = -15, earth = -10, holy = -5, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "death", damage = { 70, 150 }, chance = 10, range = 6, effect = "death area", missile = "sudden death" },
		{ element = "earth", damage = { 20, 250 }, chance = 15, length = 5, spread = 5, effect = "syrup" },
		{ element = "earth", damage = { 60, 250 }, chance = 15, radius = 4, effect = "stones" },
	},

	armor = 48, defense = 30, mitigation = 1.1,
	defenses = {
		{ heals = { 225, 250 }, chance = 15, effect = "poison hit" },
	},
})
