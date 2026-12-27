-- Monk Rival, luta de Phosphorus (Make Believe Quest, 15.30). Sala 1: tem de morrer sobre os pedestais da vocacao dele. ASSUMED(15.30): vida, dano, experiencia, corpo e resistencias. A roupa segue a arma que a criatura leva.
monster("Monk Rival", {
	health = 24000, experience = 9000, speed = 170,
	outfit = { look = 1967 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 700, 1800 } },
		{ element = "physical", damage = { 700, 1400 }, chance = 20, range = 1, effect = "hit area" },
	},

	armor = 60, defense = 60,
})
