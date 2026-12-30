monster("Grynch Clan Goblin", {
	health = 80, experience = 4, speed = 100,
	outfit = { look = 61 },
	corpse = 6002,
	pushes_items = false, illusionable = true, hostile = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 393, class = "humanoid", kills = { 2, 3, 5 }, points = 10, stars = 1, occurrence = "very rare",
		places = "They do not have a set respawn spot. They are announced to be stealing presents from a random Tibian city and spawn in the aforetold city. There are two or three messages that appear on each raid and three massive spawns of goblins.",
	},

	retarget = false,
	distance = 11, flees_below = 80, steady = 0,

	says = {
		"T'was not me hand in your pocket!",
		"Look! Cool stuff in house. Let's get it!",
		"Uhh! Nobody home! <chuckle>",
		"Me just borrowed it!",
		"Me no steal! Me found it!",
		"Me had it for five minutes. It's family heirloom now!",
		"Nice human won't hurt little, good goblin?",
		"Gimmegimme!",
		"Invite me in you lovely house plx!",
		"Other Goblin stole it!",
		"All presents mine!",
		"Me got ugly ones purse",
		"Free itans plz!",
		"Not me! Not me!",
		"Guys, help me here! Guys? Guys???",
		"That only much dust in me pocket! Honest!",
		"Can me have your stuff?",
		"Halp, Big dumb one is after me!",
		"Uh, So many shiny things!",
		"Utani hur hur hur!",
		"Mee? Stealing? Never!!!",
		"Oh what fun it is to steal a one-horse open sleigh!",
		"Must have it! Must have it!",
		"Where me put me lockpick?",
		"Catch me if you can!",
	},

	-- chances of the loot statistics of TibiaWiki, about 25,000 goblins
	loot = {
		{ "gold coin", chance = 55.25, count = 16 },
		{ "christmas present bag", chance = 30.02 },
		{ 2992, chance = 15.04, count = 3 }, -- snowball
		{ "red apple", chance = 10.2, count = 3 },
		{ "cookie", chance = 8, count = 5 },
		{ "orange", chance = 5.09, count = 2 },
		{ "lump of cake dough", chance = 4.99 },
		{ "walnut", chance = 2.05, count = 4 },
		{ 3606, chance = 1.05, count = 2 }, -- egg
		{ "candy cane", chance = 0.97, count = 3 },
		{ "snowman package", chance = 0.96 },
		{ "peanut", chance = 0.95, count = 5 },
		{ "scarf", chance = 0.83 },
		{ "bat wing", chance = 0.64, count = 3 },
		{ 2875, chance = 0.54 }, -- bottle
		{ "explorer brooch", chance = 0.47 },
		{ 3454, chance = 0.41 }, -- broom
		{ "chicken feather", chance = 0.4, count = 3 },
		{ "gingerbreadman", chance = 0.4 },
		{ "honeycomb", chance = 0.39 },
		{ "cherry", chance = 0.33, count = 4 },
		{ "blank rune", chance = 0.12 },
		{ 2983, chance = 0.12 }, -- flower bowl
		{ 2906, chance = 0.12 }, -- watch
		{ 5792, chance = 0.11 }, -- die
		{ 3047, chance = 0.11 }, -- magic light wand
		{ 2639, chance = 0.11 }, -- picture
		{ "cream cake", chance = 0.1 },
		{ "valentine's cake", chance = 0.1 },
		{ 2950, chance = 0.1 }, -- lute
		{ "scarab coin", chance = 0.1 },
		{ "orichalcum pearl", chance = 0.08 },
		{ 3003, chance = 0.08 }, -- rope
		{ 2392, chance = 0.08 }, -- small white pillow
		{ 3463, chance = 0.07 }, -- mirror
		{ "piggy bank", chance = 0.07 },
	},

	armor = 5, defense = 12, mitigation = 0.4,
	defenses = {
		{ hastens = { by = 0.5, lasts = 5 }, every = 1, chance = 15, effect = "red magic" },
	},
})
