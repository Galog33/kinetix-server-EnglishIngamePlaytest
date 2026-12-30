-- ASSUMED(15.40): the attacks, the defenses and the loot besides the midnight shard
monster("Nightslayer", {
	health = 400, experience = 250, speed = 90,
	outfit = { look = 152, head = 95, body = 95, legs = 95, feet = 95, addons = 3 },
	corpse = 18174,
	prey = false,

	bestiary = {
		number = 579, class = "human", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Hellgate around the Lightbringers basin.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "We will stop you!", "Here comes the darkness! And it's coming for you!", "You will die for your futile efforts!" },

	loot = {
		{ "midnight shard", chance = 2.06 },
	},

	resists = { earth = 100, fire = 100, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },
	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "physical", damage = { 0, 100 }, chance = 20, range = 7, missile = "throwing star" },
	},

	armor = 25, defense = 20, mitigation = 1.44,
})
