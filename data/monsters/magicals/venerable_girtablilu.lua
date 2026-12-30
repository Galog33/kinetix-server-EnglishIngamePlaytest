monster("Venerable Girtablilu", {
	health = 8500, experience = 5300, speed = 180,
	outfit = { look = 1407, head = 38, body = 58, legs = 114, feet = 2, addons = 3 },
	corpse = 36963,

	bestiary = {
		number = 2098, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Ruins of Nuur",
	},

	prefers = { nearest = 100 },
	distance = 4, steady = 70,

	says = { "We guard the gates of Suon!", "Praised be the Benevolent Sun!", "Stay out of the ruins! You have been warned!" },

	loot = {
		{ "platinum coin", chance = 70, count = 19 },
		{ "gold ingot", chance = 15.92 },
		{ "small diamond", chance = 5.36, count = 6 },
		{ "cyan crystal fragment", chance = 5.21, count = 3 },
		{ "scorpion charm", chance = 5.21 },
		{ 3039, chance = 4.91 }, -- red gem
		{ "old girtablilu carapace", chance = 4.76 },
		{ "violet gem", chance = 4.17 },
		{ "northwind rod", chance = 3.57 },
		{ "wand of cosmic energy", chance = 2.68 },
		{ "blue crystal shard", chance = 2.53 },
		{ "red crystal fragment", chance = 2.53 },
		{ "violet crystal shard", chance = 2.53 },
		{ "yellow gem", chance = 2.53 },
		{ "underworld rod", chance = 2.08 },
		{ "wand of voodoo", chance = 2.08 },
		{ "blue gem", chance = 1.93 },
		{ 23529, chance = 1.93 }, -- ring of blue plasma
		{ "green crystal fragment", chance = 1.64 },
		{ "green crystal shard", chance = 1.64 },
		{ "wand of defiance", chance = 1.34 },
		{ "wood cape", chance = 1.34 },
		{ "necrotic rod", chance = 1.04 },
		{ "springsprout rod", chance = 1.04 },
		{ "wand of decay", chance = 1.04 },
	},

	resists = { energy = -10, earth = 20, holy = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 }, effect = "blood" },
		{ element = "death", damage = { 200, 500 }, every = 2.75, chance = 30, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "earth", damage = { 200, 400 }, chance = 20, length = 4, effect = "poison hit" },
		{ element = "earth", damage = { 200, 400 }, chance = 40, radius = 3, effect = "poison hit" },
		{ "girtablilu poison wave", damage = { 200, 400 }, chance = 30 },
	},

	armor = 80, defense = 80, mitigation = 3.45,
	defenses = {
		{ hastens = { by = 0.16, lasts = 4 }, every = 1, chance = 10, effect = "poff" },
	},
})
