-- Disruptive Energy, luta de Phosphorus (Make Believe Quest, 15.30). Sala 3: explode depois de 4 segundos (script da luta). ASSUMED(15.30): aparencia.
monster("Disruptive Energy", {
	health = 50000, experience = 0, speed = 0,
	outfit = { look = 293 },
	hostile = false, pushes_creatures = false, hides_health = true,

	prefers = { nearest = 100 },

	immune = { "paralysis", "outfit", "invisibility" },

	armor = 60, defense = 60,
})
