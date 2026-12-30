monster("Tremendous Tyrant", {
	health = 11500, experience = 6950, speed = 115,
	outfit = { look = 1396, head = 60, body = 84, legs = 40, feet = 94, addons = 3 },
	corpse = 36684,
	light = { level = 3, color = 106 },

	bestiary = {
		number = 2089, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Dwelling of the Forgotten",
	},

	retarget = { every = 10, chance = 10 },
	avoids = { "poison" },

	says = { "Groooooah!", "*clink clink*" },

	loot = {
		{ "platinum coin", chance = 100, count = 24 },
		{ "gold ingot", chance = 10.815 },
		{ 3039, chance = 9.48 }, -- red gem
		{ "spellbook of warding", chance = 7.485 },
		{ "violet crystal shard", chance = 5.819 },
		{ "yellow gem", chance = 4.99 },
		{ "green crystal shard", chance = 4.987 },
		{ "blue crystal shard", chance = 4.987 },
		{ "glacier robe", chance = 4.168 },
		{ "tremendous tyrant shell", chance = 4.163 },
		{ "knight axe", chance = 4.163 },
		{ "ice rapier", chance = 3.93 },
		{ "lightning legs", chance = 3.76 },
		{ "tremendous tyrant head", chance = 3.37 },
		{ "dragonbone staff", chance = 3.331 },
		{ "wand of starstorm", chance = 3.25 },
		{ "hailstorm rod", chance = 2.498 },
		{ "wand of cosmic energy", chance = 2.498 },
		{ "elven amulet", chance = 2.498 },
		{ "warrior's shield", chance = 1.665 },
		{ "focus cape", chance = 1.665 },
	},

	resists = { energy = 20, earth = -20, ice = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "ice", damage = { 600, 650 }, chance = 40, length = 5, effect = "ice attack" },
		{ element = "ice", damage = { 600, 700 }, chance = 20, radius = 4, effect = "ice area", missile = "ice" }, -- avalanche
		{ element = "holy", damage = { 750, 950 }, chance = 30, range = 5, effect = "holy area", missile = "holy" },
	},

	armor = 71, defense = 71, mitigation = 2.99,
})
