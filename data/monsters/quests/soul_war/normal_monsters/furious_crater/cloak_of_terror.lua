monster("Cloak of Terror", {
	health = 28000, experience = 19700, speed = 250,
	outfit = { look = 1295 },
	race = "undead",
	corpse = 33801,
	pushes_creatures = false,

	bestiary = {
		number = 1928, class = "plant", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Furious Crater.",
	},

	retarget = false,
	events = { "FourthTaintBossesPrepareDeath", "CloakOfTerrorHealthLoss" },

	says = { "Power up!", "Shocked to meet you.", "You should be more positive!" },

	loot = {
		{ "crystal coin", chance = 54.46 },
		{ "ultimate health potion", chance = 12.38, count = 6 },
		{ "gold ingot", chance = 12.38 },
		{ "wand of starstorm", chance = 5.45 },
		{ "telescope eye", chance = 5.45 },
		{ 33935, chance = 4.46 }, --  crown (terror)
		{ "violet gem", chance = 3.96 },
		{ "wand of inferno", chance = 3.96 },
		{ "lightning headband", chance = 3.96 },
		{ "green gem", chance = 3.96 },
		{ "wand of voodoo", chance = 3.96 },
		{ "blue gem", chance = 1.49 },
		{ "brooch of embracement", chance = 1.49 },
		{ "wand of defiance", chance = 0.99 },
		{ "bag you desire", chance = 0.015 },
	},

	resists = { energy = 60, earth = -5, holy = 40, death = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 } },
		{ element = "energy", damage = { 1100, 1350 }, every = 4, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "energy", damage = { 1150, 1300 }, every = 3, chance = 20, range = 7, radius = 4, effect = "energy hit", aim = "target" },
		{ element = "holy", damage = { 1000, 1300 }, chance = 14, range = 7, effect = "holy", missile = "spectral bolt" },
		{ element = "holy", damage = { 800, 1200 }, chance = 24, range = 7, radius = 3, effect = "yellow spark", missile = "small holy", aim = "target" },
		{ "destroy magic walls", every = 1, chance = 30 },
	},

	armor = 107, defense = 107, mitigation = 3.19,

	on_think = function(monster, interval)
		monster:tryTeleportToPlayer("I am your terror!")
	end,
})
