-- Petrified Fanatic (Make Believe Quest, 15.30): sala entre Maior Domus e Phosphorus. Nao morre; empurra-se ate o piso ornamentado. Aparencia (estatua) conferida com imagem.
-- ASSUMED(15.30): resistencias.
monster("Petrified Fanatic", {
	health = 20000, experience = 0, speed = 170,
	outfit = { item = 54475, addons = 1 },
	pushable = true, hostile = false, pushes_items = false, pushes_creatures = false,

	prefers = { nearest = 100 },

	resists = { physical = 90, energy = 90, earth = 90, fire = 90, ice = 90, holy = 90, death = 90 },
	immune = { "paralysis", "outfit", "invisibility" },

	armor = 60, defense = 60,
})
