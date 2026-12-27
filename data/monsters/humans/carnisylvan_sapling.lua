monster("Carnisylvan Sapling", {
	health = 750, experience = 0, speed = 120,
	outfit = { look = 1419 },
	corpse = 36885,
	pushes_creatures = false,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "sapling explode", damage = { 700, 1000 }, range = 1 },
	},

	armor = 50, defense = 45,
})
