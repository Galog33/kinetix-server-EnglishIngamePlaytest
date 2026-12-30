monster("Travelling Merchant", {
	health = 110, experience = 0, speed = 86,
	outfit = { look = 132, head = 112, body = 109, legs = 109, feet = 95 },
	corpse = 18042,
	mana = 390, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_creatures = false,

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = -5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 45 } },
		{ element = "physical", damage = { 0, 40 }, chance = 15, range = 5, missile = "throwing knife" },
	},

	armor = 10, defense = 10, mitigation = 0.45,
})
