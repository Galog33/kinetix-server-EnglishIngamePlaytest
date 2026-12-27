monster("Streaked Devourer", {
	health = 7000, experience = 6300, speed = 125,
	outfit = { look = 1398 },
	corpse = 36692,

	bestiary = {
		number = 2091, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Grotto of the Lost.",
	},

	retarget = { every = 5, chance = 8 },
	distance = 4,

	loot = {
		{ "platinum coin", chance = 61.25, count = 28 },
		{ "gold ingot", chance = 14.805, count = 3 },
		{ "streaked devourer maw", chance = 12.119, count = 2 },
		{ "streaked devourer eyes", chance = 8.076, count = 2 },
		{ 3039, chance = 4.042 }, -- red gem
		{ "streaked devourer legs", chance = 1.348 },
		{ "yellow gem", chance = 1.348 },
		{ "crystal mace", chance = 1.348 },
		{ "mercenary sword", chance = 1.348 },
		{ "noble axe", chance = 1.12 },
		{ "ornate crossbow", chance = 0.962 },
		{ "relic sword", chance = 0.884 },
		{ "guardian halberd", chance = 2.695 },
		{ "warrior's axe", chance = 1.348 },
		{ "giant sword", chance = 0.726 },
		{ "war axe", chance = 4.042 },
	},

	resists = { fire = 10, ice = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "fire", damage = { 800, 900 }, chance = 30, radius = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 580, 620 }, chance = 20, range = 5, radius = 3, effect = "fire attack", missile = "fire", aim = "target" },
		{ "devourer death wave", damage = { 730, 770 }, chance = 40 },
	},

	armor = 62, defense = 62, mitigation = 1.6,
})
