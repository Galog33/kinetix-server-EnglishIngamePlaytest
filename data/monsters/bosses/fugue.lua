-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Lion Commander.
monster("Fugue", {
	description = "Fugue",
	health = 32000, experience = 23000, speed = 125,
	outfit = { look = 1317, head = 38, body = 76, legs = 57, feet = 114, addons = 3 },
	prey = false,

	says = {
		"Who are you? Well too bad, you weren't our target!",
		"You don't deserve this!",
		"Kesar does not belong here!",
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1444 } },
		{ element = "ice", damage = { 500, 1500 }, chance = 15, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "death", damage = { 300, 800 }, chance = 16, length = 5, spread = 3, effect = "death area" },
	},

	armor = 86, defense = 86,
})
