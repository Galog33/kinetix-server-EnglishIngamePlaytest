monster("Tremendous Tyrant", {
	health = 11500, experience = 6100, speed = 115,
	outfit = { look = 1396, head = 60, body = 84, legs = 40, feet = 94, addons = 3 },
	corpse = 36684,
	light = { level = 3, color = 106 },

	bestiary = {
		number = 2089, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Dwelling of the Forgotten",
	},

	retarget = { every = 10, chance = 10 },
	avoids = { "poison" },

	loot = {
		{ "platinum coin", chance = 64.05, count = 24 },
		{ "gold ingot", chance = 10.815, count = 2 },
		{ 3039, chance = 13.313 }, -- red gem
		{ "violet crystal shard", chance = 5.819, count = 3 },
		{ "green crystal shard", chance = 4.987 },
		{ "blue crystal shard", chance = 4.987 },
		{ "tremendous tyrant shell", chance = 4.163 },
		{ "yellow gem", chance = 8.317 },
		{ "spellbook of warding", chance = 7.485 },
		{ "wand of starstorm", chance = 0.833 },
		{ "ice rapier", chance = 1.665 },
		{ "hailstorm rod", chance = 2.498 },
		{ "knight axe", chance = 4.163 },
		{ "dragonbone staff", chance = 3.331 },
		{ "tremendous tyrant head", chance = 7.485 },
		{ "wand of cosmic energy", chance = 2.498 },
		{ "warrior's shield", chance = 1.665 },
		{ "elven amulet", chance = 2.498 },
		{ "focus cape", chance = 1.665 },
		{ "glacier robe", chance = 4.168 },
	},

	resists = { energy = 20, earth = -20, ice = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "ice", damage = { 600, 650 }, chance = 40, length = 5, effect = "ice attack" },
		{ element = "ice", damage = { 600, 700 }, chance = 20, radius = 4, effect = "ice area", missile = "ice" }, -- avalanche
		{ element = "holy", damage = { 750, 950 }, chance = 30, range = 5, effect = "holy area", missile = "holy" },
	},

	armor = 71, defense = 71, mitigation = 1.88,
})
