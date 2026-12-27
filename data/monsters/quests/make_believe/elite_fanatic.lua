-- Elite Fanatic (Make Believe Quest, 15.30): sala entre Maior Domus e Phosphorus. Vira pedra com 40% da vida (script da sala). Aparencia conferida com imagem.
-- ASSUMED(15.30): vida, dano, experiencia e resistencias.
monster("Elite Fanatic", {
	health = 20000, experience = 0, speed = 170,
	outfit = { look = 1964, addons = 1 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	resists = { holy = 30 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 400, 1200 } },
		{ element = "earth", damage = { 500, 1000 }, chance = 15, radius = 3, effect = "green rings" },
	},

	armor = 60, defense = 60,
})
