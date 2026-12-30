monster("Tentacle of the Deep Terror", {
	description = "a tentacle of the Deep Terror",
	health = 25500, experience = 0, speed = 175,
	outfit = { look = 681 },
	race = "venom",

	retarget = { every = 5, chance = 8 },
	flees_below = 800,

	loot = {
		{ "platinum coin" },
	},

	resists = { energy = 20, earth = 100, fire = 50, holy = -30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 88, attack = 100 },
		{ "blightwalker curse", chance = 10 },
		{ element = "life drain", damage = { 65, 135 }, chance = 14, radius = 4, effect = "green magic" },
		{ drunk = 35, chance = 20, radius = 7, effect = "poison hit" },
	},

	armor = 15, defense = 15,
	defenses = {
		{ heals = { 225, 850 }, chance = 20, effect = "blue magic" },
	},
})
