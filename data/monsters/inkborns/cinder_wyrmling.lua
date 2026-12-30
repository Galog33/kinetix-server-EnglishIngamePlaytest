-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Cinder Wyrmling", {
	health = 2350, experience = 2350, speed = 125,
	outfit = { look = 1850, head = 77, body = 94, legs = 94, feet = 79, addons = 1 },
	race = "fire",
	corpse = 51509,

	bestiary = {
		number = 2670, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Crumbling Caverns.",
	},

	says = { "Snarrrl!", "Fchchch!", "Chirp!" },

	loot = {
		{ 3031, chance = 84.23, count = 100 }, -- gold coin
		{ 3035, chance = 64.55, count = 10 }, -- platinum coin
		{ "red crystal fragment", chance = 8.02, count = 3 },
		{ "small ruby", chance = 5.56, count = 4 },
		{ "book with a dragon", chance = 3.18 },
		{ 3039, chance = 0.57 }, -- red gem
		{ "magma coat", chance = 0.42 },
		{ "wand of dragonbreath", chance = 0.35 },
		{ "dragon shield", chance = 0.18 },
		{ "magma monocle", chance = 0.18 },
	},

	resists = { physical = 5, earth = -5, fire = 20, ice = -10, holy = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "fire", damage = { 0, 200 }, chance = 100, range = 1, effect = "fire attack" },
		{ "melee", damage = { 0, 200 } },
		{ element = "fire", damage = { 100, 300 }, chance = 18, range = 4, effect = "fire area", missile = "fire" },
		{ element = "fire", damage = { 120, 280 }, chance = 14, length = 5, spread = 3, effect = "fire area" },
	},

	armor = 38, defense = 38, mitigation = 1.48,
})
