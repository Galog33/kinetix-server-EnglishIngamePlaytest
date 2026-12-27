-- Storm, luta de Phosphorus (Make Believe Quest, 15.30). Sala 2: nuvem que nao pode ser ferida; anda sem rumo e prende quem esta perto (script da luta).
monster("Storm", {
	health = 50000, experience = 0, speed = 100,
	outfit = { look = 1975 },
	hostile = false, pushes_creatures = false, hides_health = true,

	prefers = { nearest = 100 },

	immune = { "paralysis", "outfit", "invisibility" },

	armor = 60, defense = 60,
})
