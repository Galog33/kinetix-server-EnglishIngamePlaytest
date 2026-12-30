-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Haunted Hunter", {
	health = 23000, experience = 19500, speed = 240,
	outfit = { look = 1889 },
	race = "undead",
	corpse = 52571,

	bestiary = {
		number = 2762, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Forgotten Crypt.",
	},

	says = { "Uhhhh!", "<rattle>" },

	loot = {
		{ "crystal coin", chance = 38.68 },
		{ "deadly fangs", chance = 5.49 },
		{ "small sapphire", chance = 5.2, count = 15 },
		{ "cyan crystal fragment", chance = 4.57, count = 4 },
		{ "toe nails", chance = 2.57 },
		{ "crystallized death", chance = 2.42 },
		{ "blue crystal shard", chance = 2.38, count = 4 },
		{ "crystalline armor", chance = 1.98 },
		{ "blue gem", chance = 1.92, count = 4 },
		{ "crystal crossbow", chance = 1.11 },
	},

	resists = { physical = -3, energy = -6, earth = 15, fire = 9, ice = -9, holy = 6, death = -12 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 850 } },
		{ element = "physical", damage = { 850, 1300 }, chance = 18, range = 7, effect = "explosion hit", missile = "spectral bolt" },
		{ element = "death", damage = { 800, 1250 }, chance = 14, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "earth", damage = { 750, 1150 }, chance = 12, length = 6, spread = 3, effect = "green rings" },
	},

	armor = 90, defense = 90, mitigation = 4.87,
})
