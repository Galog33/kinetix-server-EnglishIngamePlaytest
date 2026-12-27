monster("Silencer", {
	health = 5400, experience = 5100, speed = 235,
	outfit = { look = 585 },
	corpse = 20155,

	bestiary = {
		number = 1014, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "All over the Roshamuul surface and Nightmare Isles.",
	},

	retarget = { every = 4, chance = 5 },
	avoids = { "fire", "energy" },
	events = { "RoshamuulKillsDeath" },

	says = { "Prrrroooaaaah!!! PRROAAAH!!", "Hussssssh!!" },
	shouts = { "PRRRROOOOOAAAAAHHHH!!!", "HUUUSSSSSSSSH!!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", count = 8 },
		{ 3049, chance = 1.2 }, -- stealth ring
		{ "boots of haste", chance = 0.36 },
		{ "dark shield", chance = 2 },
		{ "assassin star", chance = 7.6, count = 10 },
		{ "diamond sceptre", chance = 0.96 },
		{ "haunted blade", chance = 2 },
		{ "titan axe", chance = 2.2 },
		{ "shadow sceptre", chance = 0.64 },
		{ "glorious axe", chance = 2.4 },
		{ "terra legs", chance = 0.96 },
		{ "terra boots", chance = 0.48 },
		{ "cluster of solace", chance = 4.56 },
		{ "silencer claws", chance = 17 },
		{ "silencer resonating chamber", chance = 8.41 },
	},

	resists = { physical = 5, energy = 15, earth = 100, fire = 30, ice = 15, holy = -25, death = 65 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 315 }, over_time = { condition = "poison", total = 600, every = 4 } },
		{ "silencer skill reducer", chance = 10, range = 3 },
		{ element = "mana drain", damage = { 40, 150 }, chance = 15, radius = 4, effect = "red magic", missile = "onyx arrow", aim = "target" },
	},

	armor = 71, defense = 20, mitigation = 1.82,
	defenses = {
		{ hastens = { by = 0.45, lasts = 5 }, chance = 15, effect = "red magic" },
		{ heals = { 220, 425 }, chance = 10, effect = "blue magic" },
	},
})
