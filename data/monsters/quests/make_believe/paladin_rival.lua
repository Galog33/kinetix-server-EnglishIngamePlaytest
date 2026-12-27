-- Paladin Rival, luta de Phosphorus (Make Believe Quest, 15.30). Sala 1: tem de morrer sobre os pedestais da vocacao dele. ASSUMED(15.30): vida, dano, experiencia, corpo e resistencias. A roupa segue a arma que a criatura leva.
monster("Paladin Rival", {
	health = 22000, experience = 9000, speed = 170,
	outfit = { look = 1966 },
	corpse = 4240,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 900 } },
		{ element = "physical", damage = { 700, 1500 }, chance = 20, range = 7, effect = "blood", missile = "onyx arrow" },
		{ element = "holy", damage = { 600, 1300 }, chance = 20, range = 7, effect = "holy", missile = "holy" },
	},

	armor = 60, defense = 60,
})
