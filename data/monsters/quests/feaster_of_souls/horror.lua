-- ASSUMED(15.40): its numbers; its look is the one on TibiaWiki.
monster("Horror", {
	health = 12000, experience = 0, speed = 190,
	outfit = { look = 273, head = 0, body = 0, legs = 0, feet = 0, addons = 0 },
	race = "blood",
	distance = 4,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "energy", damage = { 300, 800 }, chance = 30, range = 7, effect = "energy hit", missile = "energy" },
	},

	armor = 50, defense = 50,
	defenses = {
		{ heals = { 500, 1000 }, chance = 20, radius = 5, effect = "blue magic" },
	},
})
