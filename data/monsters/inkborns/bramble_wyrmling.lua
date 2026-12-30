-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Bramble Wyrmling", {
	health = 2350, experience = 2350, speed = 125,
	outfit = { look = 1850, head = 43, body = 43, legs = 52, feet = 72, addons = 3 },
	race = "ink",
	corpse = 51501,

	bestiary = {
		number = 2671, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Book World.",
	},

	says = { "Fchchch!", "Snarrrl!", "Chirp!" },

	loot = {
		{ 3031, chance = 84.78, count = 100 }, -- gold coin
		{ 3035, chance = 65.2, count = 10 }, -- platinum coin
		{ "green crystal fragment", chance = 8.42, count = 3 },
		{ "small emerald", chance = 6.4, count = 4 },
		{ "book with a dragon", chance = 3.7 },
		{ "terra mantle", chance = 0.45 },
		{ "terra hood", chance = 0.42 },
		{ "dragon shield", chance = 0.23 },
		{ "green gem", chance = 0.1 },
		{ "dragonbone staff", chance = 0.07 },
	},

	resists = { physical = 5, earth = 20, fire = -5, holy = 5, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 100, 300 }, chance = 18, range = 7, radius = 2, effect = "small plants", missile = "small earth", aim = "target" },
		{ element = "earth", damage = { 150, 500 }, chance = 12, length = 5, spread = 3, effect = "big plants" },
	},

	armor = 38, defense = 38, mitigation = 1.48,
})
