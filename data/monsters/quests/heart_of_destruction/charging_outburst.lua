monster("Charging Outburst", {
	description = "Charging Outburst",
	health = 12000, experience = 50000, speed = 150,
	outfit = { look = 876, head = 77, body = 82, legs = 82, addons = 3 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 2, chance = 25 },
	events = { "ChargingOutDeath" },

	resists = { physical = -50, energy = 70, earth = 50, fire = 50, ["life drain"] = 80, drown = 50, ice = 80, holy = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 1800 } },
		{ element = "death", damage = { 300, 500 }, chance = 25, radius = 3, effect = "energy hit" },
		{ element = "physical", damage = { 450, 900 }, chance = 25, radius = 8, effect = "blocked hit" },
		{ element = "physical", damage = { 600, 1000 }, chance = 25, length = 8, effect = "blocked hit" },
		{ "anomaly break", chance = 40 },
		{ "outburst explode", damage = { 1500, 2000 }, every = 10 },
	},

	armor = 100, defense = 100,
})
