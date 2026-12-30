monster("Cobra Vizier", {
	health = 8500, experience = 7650, speed = 160,
	outfit = { look = 1217, head = 19, body = 19, legs = 67, feet = 78 },
	corpse = 31639,

	bestiary = {
		number = 1824, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Cobra Bastion.",
	},

	prefers = { nearest = 100 },

	says = { "Feel the cobras wrath!" },
	shouts = { "COMBINE FORCES MY BRETHEN!", "OH NO, YOU WON'T!" },

	loot = {
		{ "platinum coin", chance = 85.48, count = 4 },
		{ "terra rod", chance = 31.6 },
		{ "cobra crest", chance = 16.13 },
		{ "terra boots", chance = 14 },
		{ "terra hood", chance = 13.71 },
		{ "snakebite rod", chance = 12.4 },
		{ "cyan crystal fragment", chance = 10.805 },
		{ 282, chance = 6.91 }, -- giant shimmering pearl
		{ 3039, chance = 6.45 }, -- red gem
		{ "green crystal fragment", chance = 5.07 },
		{ "gemmed figurine", chance = 4.84 },
		{ "violet crystal shard", chance = 4.07 },
		{ "emerald bangle", chance = 3.35 },
		{ "red crystal fragment", chance = 3.23 },
		{ "green gem", chance = 2.98 },
		{ "serpent sword", chance = 2.42 },
		{ "onyx chip", chance = 0.934, count = 3 },
	},

	resists = { physical = 10, earth = 100, holy = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 480 } },
		{ "explosion wave", damage = { 280, 400 }, chance = 15 },
		{ element = "earth", damage = { 350, 520 }, chance = 12, radius = 4, effect = "green rings", missile = "small earth", aim = "target" },
		{ "death chain", damage = { 550, 800 }, every = 4, chance = 30, range = 3 },
	},

	armor = 82, defense = 82, mitigation = 3.68,
	defenses = {
		{ hastens = { by = 0.25, lasts = 5 }, chance = 8, effect = "green magic" },
	},
})
