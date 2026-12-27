monster("Shadow Tentacle", {
	health = 22500, experience = 0, speed = 175,
	outfit = { look = 681 },
	race = "venom",
	corpse = 24256,

	retarget = { every = 5, chance = 8 },
	flees_below = 800,

	resists = { physical = -10, energy = 20, earth = 100, fire = 50, ["life drain"] = 100, ice = 50, holy = -30, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 88, attack = 100 },
		{ "blightwalker curse", chance = 10 },
		{ element = "life drain", damage = { 65, 135 }, chance = 14, radius = 4, effect = "green magic" },
		{ drunk = 35, chance = 20, radius = 7, effect = "poison hit" },
		{ element = "death", damage = { 165, 535 }, chance = 14, effect = "death area" },
	},

	armor = 15, defense = 15,
	defenses = {
		{ heals = { 225, 850 }, chance = 20, effect = "blue magic" },
	},
})
