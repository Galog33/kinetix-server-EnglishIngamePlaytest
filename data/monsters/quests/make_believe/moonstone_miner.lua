-- Moonstone Miner, luta de Mimar Haffar (Make Believe Quest, 15.30). Deixa os cristais que carregam os canhoes.
-- Aparencia conferida com imagem da luta (caixa de cristais e picareta = addon 1).
-- ASSUMED(15.30): vida, dano, experiencia, corpo e um cristal em cada corpo.
monster("Moonstone Miner", {
	health = 6500, experience = 4000, speed = 120,
	outfit = { look = 1952, addons = 1 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	loot = {
		{ 54267 }, -- moonsilver crystals
	},

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 450 } },
	},

	armor = 60, defense = 60,
})
