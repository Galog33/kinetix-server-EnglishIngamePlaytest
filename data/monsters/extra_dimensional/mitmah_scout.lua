monster("Mitmah Scout", {
	health = 3940, experience = 3230, speed = 140,
	outfit = { look = 1709 },
	race = "venom",
	corpse = 44667,

	bestiary = {
		number = 2460, class = "extra dimensional", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Iksupan Waterways",
	},

	retarget = { every = 2, chance = 15 },
	distance = 4, critical = 3,

	says = { "Die for us!", "Humans ought to be extinct!", "This belongs to us now!" },

	loot = {
		{ "platinum coin", count = 10 },
		{ "broken mitmah necklace", chance = 17.18, count = 2 },
		{ "brown crystal splinter", chance = 7.62 },
		{ 281, chance = 7.4 }, -- giant shimmering pearl
		{ "green crystal splinter", chance = 6.89 },
		{ "strong health potion", chance = 6.17, count = 3 },
		{ "opal", chance = 4.08 },
		{ "onyx chip", chance = 3.67 },
		{ "gold ingot", chance = 2.88 },
		{ 3037, chance = 2.45 }, -- yellow gem
		{ "prismatic quartz", chance = 2.41 },
		{ "ruby necklace", chance = 1.81 },
		{ "gold-brocaded cloth", chance = 1.34 },
		{ "drill bolt", chance = 1.27, count = 10 },
		{ "ceremonial brush", chance = 0.576 },
		{ 3040, chance = 0.32 }, -- gold nugget
		{ "ornate crossbow", chance = 0.14 },
	},

	resists = { physical = 5, energy = -5, earth = -15, fire = 10, ice = 15, holy = -10, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 250, 400 }, chance = 20, radius = 4, effect = "poff" },
		{ element = "energy", damage = { 200, 400 }, chance = 25, range = 5, effect = "energy area", missile = "power bolt" },
	},

	armor = 45, defense = 40, mitigation = 3.22,
	defenses = {
		{ heals = { 50, 180 }, chance = 5, effect = "blue magic" },
	},
})
