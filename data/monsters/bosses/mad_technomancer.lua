monster("Mad Technomancer", {
	description = "mad technomancer",
	health = 1800, experience = 55, speed = 100,
	outfit = { look = 66 },
	corpse = 6015,
	illusionable = true, reward_boss = true,

	retarget = { every = 0.5, chance = 25 },
	distance = 4, flees_below = 150,
	avoids = { "energy" },

	says = {
		"I'm going to make them an offer they can't refuse.",
		"My masterplan cannot fail!",
		"Gentlemen, you can't fight here! This is the War Room!",
		"I love the smell of firebombs in the morning.",
	},

	loot = {
		{ 396, chance = 1000 }, -- technomancer beard
		{ "iron ore", chance = 2.6 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -5, earth = 100, fire = 100, ice = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 40 },
		{ element = "fire", damage = { 50, 120 }, every = 1, chance = 10, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "physical", damage = { 55, 105 }, every = 1, chance = 34, range = 7, missile = "large rock" },
		{ element = "mana drain", damage = { 50, 80 }, every = 1, chance = 25, range = 7 },
	},

	armor = 15, defense = 15,
	defenses = {
		{ heals = { 75, 325 }, every = 1, chance = 50, effect = "blue magic" },
	},
})
