-- Sorcerer Rival, luta de Phosphorus (Make Believe Quest, 15.30). Sala 1: tem de morrer sobre os pedestais da vocacao dele. ASSUMED(15.30): vida, dano, experiencia, corpo e resistencias. A roupa segue a arma que a criatura leva.
monster("Sorcerer Rival", {
	health = 20000, experience = 9000, speed = 170,
	outfit = { look = 1968 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 600 } },
		{ element = "energy", damage = { 700, 1500 }, chance = 20, range = 6, effect = "energy hit", missile = "energy ball" },
		{ element = "fire", damage = { 700, 1400 }, chance = 20, range = 6, effect = "burning", missile = "fire" },
	},

	armor = 60, defense = 60,
})
