monster("Charged Anomaly", {
	health = 18000, experience = 0, speed = 50,
	outfit = { look = 876, head = 80, body = 6, legs = 5, feet = 80, addons = 1 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 2, chance = 25 },
	events = { "ChargedAnomalyDeath" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 900, 2100 } },
		{ element = "energy", damage = { 500, 900 }, chance = 25, radius = 3, effect = "big clouds" },
		{ element = "energy", damage = { 350, 700 }, chance = 25, length = 7, effect = "energy area" },
		{ element = "energy", damage = { 500, 800 }, chance = 25, length = 7, effect = "yellow energy" },
		{ "anomaly break", chance = 40 },
		{ "charge vortex", every = 9 },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = 0, chance = 25, radius = 8, effect = "blue magic" },
	},
})
