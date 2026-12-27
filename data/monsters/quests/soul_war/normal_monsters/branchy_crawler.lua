monster("Branchy Crawler", {
	health = 27000, experience = 17860, speed = 235,
	outfit = { look = 1297 },
	corpse = 33809,
	pushes_creatures = false,

	bestiary = {
		number = 1931, class = "plant", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Rotten Wasteland.",
	},

	retarget = false,
	events = { "FourthTaintBossesPrepareDeath" },

	says = { "Bones are just sticks. They break easily.", "Decay!", "I'll make you crawl, too!" },

	loot = {
		{ "crystal coin", chance = 55.48 },
		{ "gold ingot", chance = 9.09 },
		{ "ultimate health potion", chance = 8.81, count = 8 },
		{ "roots", chance = 6 },
		{ "blue gem", chance = 1.9 },
		{ "crawler's essence", chance = 1.45 },
		{ "terra legs", chance = 0.97 },
		{ "green gem", chance = 0.8 },
		{ "hammer of wrath", chance = 0.76 },
		{ "violet gem", chance = 0.65 },
		{ "crystal crossbow", chance = 0.63 },
		{ "nightmare blade", chance = 0.54 },
		{ "twiceslicer", chance = 0.42 },
		{ "crystalline sword", chance = 0.39 },
		{ "ruthless axe", chance = 0.33 },
		{ "bag you desire", chance = 0.015 },
	},

	resists = { energy = -5, earth = 50, fire = -9, holy = 40, death = -15 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 950 } },
		{ element = "earth", damage = { 1100, 1300 }, chance = 15, range = 7, effect = "green rings", missile = "piercing bolt" },
		{ element = "earth", damage = { 1000, 1280 }, chance = 22, radius = 4, effect = "small plants", aim = "target" },
		{ element = "holy", damage = { 1100, 1250 }, chance = 22, radius = 4, effect = "holy" },
		{ element = "holy", damage = { 1100, 1400 }, chance = 15, range = 7, effect = "holy area", missile = "small holy" },
		{ "root", chance = 1 },
	},

	armor = 100, defense = 100, mitigation = 3.04,

	on_think = function(monster, interval)
		monster:tryTeleportToPlayer("My growth is your death!")
	end,
})
