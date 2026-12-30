monster("Varnished Diremaw", {
	health = 9000, experience = 6300, speed = 120,
	outfit = { look = 1397 },
	corpse = 36688,
	light = { level = 3, color = 71 },

	bestiary = {
		number = 2090, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Dwelling of the Forgotten.",
	},

	retarget = { every = 5, chance = 10 },

	says = { "*clic clicclicclic*", "Chchchchch." },

	loot = {
		{ "platinum coin", chance = 100, count = 11 },
		{ "terra rod", chance = 34.3 },
		{ "emerald bangle", chance = 16.258 },
		{ "brown crystal splinter", chance = 11.7 },
		{ 3039, chance = 9.292 }, -- red gem
		{ "green crystal splinter", chance = 8.68 },
		{ "small diamond", chance = 8.514 },
		{ "violet crystal shard", chance = 8.514 },
		{ "small emerald", chance = 8.514 },
		{ "varnished diremaw legs", chance = 7.68 },
		{ "cyan crystal fragment", chance = 7.68 },
		{ "green crystal shard", chance = 6.27 },
		{ "varnished diremaw brainpan", chance = 6.01 },
		{ "green gem", chance = 5.416 },
		{ "hailstorm rod", chance = 5.416 },
		{ "springsprout rod", chance = 3.61 },
		{ "diamond sceptre", chance = 2.319 },
		{ "wand of starstorm", chance = 2.319 },
		{ "glacier shoes", chance = 2.319 },
		{ "wood cape", chance = 2.319 },
		{ "spellbook of warding", chance = 1.549 },
		{ "fur armor", chance = 1.435 },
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

	armor = 50, defense = 5, mitigation = 2.54,
})
