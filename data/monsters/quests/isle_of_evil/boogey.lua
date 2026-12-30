monster("Boogey", {
	description = "Boogey",
	health = 930, experience = 475, speed = 200,
	outfit = { look = 300, addons = 1 },
	race = "undead",
	corpse = 8127,
	reward_boss = true,

	boss = { number = 567, rank = "bane" },

	retarget = { every = 5, chance = 10 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"Since you didn't eat your spinach Bogey comes to get you!",
		"Too bad you did not eat your lunch, now I have to punish you!",
		"Even if you beat me, I'll hide in your closet until you one day drop your guard!",
		"You better had believe in me!",
		"I'll take you into the darkness ... forever!",
	},

	loot = {
		{ 9379, chance = 1 }, -- heavy metal t-shirt
		{ 9385, chance = 1 }, -- club of the fury
		{ 9384, chance = 1 }, -- scythe of the reaper
		{ 9378, chance = 1 }, -- musician's bow
	},

	resists = { energy = -10, earth = 40, fire = -10, ["life drain"] = 100, drown = 100, ice = 25, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 }, every = 1.2 },
		{ element = "physical", damage = { 0, 30 }, every = 1.5, chance = 30, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "death", damage = { 12, 20 }, every = 1.5, chance = 30, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "physical", damage = { 20, 30 }, every = 1.5, chance = 40, effect = "death area" },
	},

	armor = 30, defense = 30, mitigation = 0.64,
	defenses = {
		{ heals = { 80, 120 }, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Demon Skeleton", every = 4, chance = 40 },
	},
})
