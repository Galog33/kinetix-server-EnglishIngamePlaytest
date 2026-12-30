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

	says = { "Gouuubaaah!", "shleeeeeech" },

	loot = {
		{ "platinum coin", chance = 100, count = 28 },
		{ "gold ingot", chance = 14.805 },
		{ "streaked devourer maw", chance = 12.119 },
		{ 3039, chance = 9.31 }, -- red gem
		{ "streaked devourer eyes", chance = 8.076 },
		{ "streaked devourer legs", chance = 5.29 },
		{ "yellow gem", chance = 3.52 },
		{ "guardian halberd", chance = 2.695 },
		{ "crystal mace", chance = 1.348 },
		{ "mercenary sword", chance = 1.348 },
		{ "warrior's axe", chance = 1.348 },
		{ "noble axe", chance = 1.12 },
		{ "war axe", chance = 1.05 },
		{ "ornate crossbow", chance = 0.962 },
		{ "relic sword", chance = 0.884 },
		{ "giant sword", chance = 0.726 },
	},

	resists = { fire = 10, ice = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "fire", damage = { 800, 900 }, chance = 30, radius = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 580, 620 }, chance = 20, range = 5, radius = 3, effect = "fire attack", missile = "fire", aim = "target" },
		{ "devourer death wave", damage = { 730, 770 }, chance = 40 },
	},

	armor = 62, defense = 62, mitigation = 2.54,
})
