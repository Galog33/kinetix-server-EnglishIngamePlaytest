-- Moonsilver Guardian, luta de Maior Domus (Make Believe Quest, 15.30). Cada um morto carrega as placas; a cura em area e do script da luta.
-- Aparencia conferida com imagem da luta. ASSUMED(15.30): vida, dano, experiencia, corpo e resistencias.
monster("Moonsilver Guardian", {
	health = 9000, experience = 6000, speed = 170,
	outfit = { look = 1956, addons = 1 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	resists = { holy = 30 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 250, 800 } },
		{ element = "fire", damage = { 400, 800 }, chance = 15, range = 5, radius = 1, effect = "burning", missile = "fire", aim = "target" },
	},

	armor = 60, defense = 60,
})
