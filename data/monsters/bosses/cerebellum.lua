monster("Cerebellum", {
	description = "Cerebellum",
	health = 20000, experience = 0, speed = 0,
	outfit = { item = 32572 },
	race = "undead",
	corpse = 32576,
	shy = true,

	prefers = {},

	says = {
		"Feel the power of death unleashed!",
		"I will rule again and my realm of death will span the world!",
		"My lich-knights will conquer this world for me!",
	},

	resists = { ice = -30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "energy", damage = { 90, 180 }, chance = 50, range = 7, missile = "energy" },
		{ "heal brain head", chance = 10 },
	},

	armor = 78, defense = 78, mitigation = 3.27,
	defenses = {
		{ heals = { 50, 200 }, chance = 15, effect = "blue magic" },
	},
})
