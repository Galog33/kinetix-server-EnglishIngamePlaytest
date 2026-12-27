-- Moonsilver Augur, luta de Phosphorus (Make Believe Quest, 15.30). Dificuldade 10: surge no destino de cada rival. ASSUMED(15.30): vida, dano, experiencia, corpo e resistencias e aparencia.
monster("Moonsilver Augur", {
	health = 9000, experience = 6000, speed = 170,
	outfit = { look = 1969, addons = 3 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },
	distance = 4,

	resists = { holy = 30 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 600 } },
		{ element = "energy", damage = { 500, 1100 }, chance = 20, range = 6, effect = "energy hit", missile = "energy ball" },
		{ element = "ice", damage = { 500, 1000 }, chance = 20, range = 6, effect = "ice attack", missile = "small ice" },
	},

	armor = 60, defense = 60,
})
