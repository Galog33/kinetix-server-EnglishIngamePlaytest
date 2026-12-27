-- Knight Rival, luta de Phosphorus (Make Believe Quest, 15.30). Sala 1: tem de morrer sobre os pedestais da vocacao dele. ASSUMED(15.30): vida, dano, experiencia, corpo e resistencias. A roupa segue a arma que a criatura leva.
monster("Knight Rival", {
	health = 26000, experience = 9000, speed = 170,
	outfit = { look = 1964 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 700, 1900 } },
		{ element = "physical", damage = { 600, 1300 }, chance = 20, radius = 2, effect = "hit area" },
	},

	armor = 60, defense = 60,
})
