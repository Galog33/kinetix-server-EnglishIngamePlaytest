-- Moonsilver Protector, luta de Phosphorus (Make Believe Quest, 15.30). Sala 1. ASSUMED(15.30): vida, dano, experiencia, corpo e resistencias e aparencia (roupa nova da 15.30 sem criatura identificada).
monster("Moonsilver Protector", {
	health = 10000, experience = 6500, speed = 170,
	outfit = { look = 1965 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	resists = { holy = 30 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 900 } },
		{ element = "holy", damage = { 400, 800 }, chance = 20, range = 6, effect = "holy", missile = "holy" },
	},

	armor = 60, defense = 60,
})
