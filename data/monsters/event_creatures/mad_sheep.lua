-- Comes out of a broken spellwand. ASSUMED(15.40): everything but its name; it is made from the black sheep
monster("Mad Sheep", {
	health = 20, experience = 0, speed = 58,
	outfit = { look = 14 },
	corpse = 5994,
	mana = 250, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false, prey = false,

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Maeh" },

	resists = { fire = -5 },

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 1, defense = 5, mitigation = 0.05,
})
