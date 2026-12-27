-- Moonsilver Sentinel, luta de Phosphorus (Make Believe Quest, 15.30). Sala 2, volta sempre que morre. Aparencia conferida com imagem. ASSUMED(15.30): vida, dano, experiencia, corpo e resistencias.
monster("Moonsilver Sentinel", {
	health = 12000, experience = 7500, speed = 170,
	outfit = { look = 1956, addons = 2 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	resists = { holy = 30 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 1000 } },
		{ element = "physical", damage = { 400, 900 }, chance = 20, range = 4, effect = "blood", missile = "spear" },
	},

	armor = 60, defense = 60,
})
