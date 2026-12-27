-- Moonsilver Custodian, luta de Mimar Haffar (Make Believe Quest, 15.30). Sai das celas do andar de cima e desce para ajudar o boss.
-- Aparencia conferida com imagem da luta. ASSUMED(15.30): vida, dano, experiencia, corpo e resistencias.
monster("Moonsilver Custodian", {
	health = 14000, experience = 9000, speed = 170,
	outfit = { look = 1956 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	resists = { holy = 30 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 900 } },
		{ element = "holy", damage = { 500, 900 }, chance = 20, range = 5, radius = 1, effect = "holy", missile = "holy", aim = "target" },
	},

	armor = 60, defense = 60,
})
