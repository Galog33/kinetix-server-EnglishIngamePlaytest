monster("Varnished Diremaw", {
	health = 9000, experience = 5900, speed = 120,
	outfit = { look = 1397 },
	corpse = 36688,
	light = { level = 3, color = 71 },

	bestiary = {
		number = 2090, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Dwelling of the Forgotten.",
	},

	retarget = { every = 5, chance = 10 },

	loot = {
		{ "platinum coin", chance = 61.25, count = 18 },
		{ "terra rod", chance = 26.329 },
		{ "emerald bangle", chance = 16.258 },
		{ "brown crystal splinter", chance = 7.744, count = 3 },
		{ 3039, chance = 9.292 }, -- red gem
		{ "green crystal splinter", chance = 5.416, count = 3 },
		{ "small diamond", chance = 8.514, count = 6 },
		{ "varnished diremaw legs", chance = 11.611, count = 4 },
		{ "violet crystal shard", chance = 8.514, count = 3 },
		{ "cyan crystal fragment", chance = 4.646 },
		{ "varnished diremaw brainpan", chance = 2.319 },
		{ "green gem", chance = 5.416 },
		{ "small emerald", chance = 8.514, count = 5 },
		{ "green crystal shard", chance = 10.062, count = 3 },
		{ "hailstorm rod", chance = 5.416 },
		{ "diamond sceptre", chance = 2.319 },
		{ "wand of starstorm", chance = 2.319 },
		{ "springsprout rod", chance = 6.195 },
		{ "glacier shoes", chance = 2.319 },
		{ "spellbook of warding", chance = 1.549 },
		{ "fur armor", chance = 1.435 },
		{ "wood cape", chance = 2.319 },
		{ "haunted blade", chance = 1.199 },
		{ "glacier kilt", chance = 0.77 },
		{ "crown shield", chance = 0.77 },
	},

	resists = { physical = -5, energy = 15, earth = -5, ice = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "ice", damage = { 700, 750 }, chance = 30, radius = 4, effect = "ice attack", missile = "ice", aim = "target" }, -- avalanche
		{ element = "holy", damage = { 730, 750 }, chance = 50, radius = 3, effect = "holy area" },
		{ element = "ice", damage = { 800, 850 }, chance = 40, range = 4, missile = "ice" },
	},

	armor = 50, defense = 5, mitigation = 1.6,
})
