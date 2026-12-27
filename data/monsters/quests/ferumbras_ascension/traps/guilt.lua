monster("Guilt", {
	description = "Guilt",
	health = 2000, experience = 320, speed = 0,
	outfit = { look = 583 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 2, chance = 8 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 200, 500 }, chance = 50, range = 7, missile = "energy" },
	},

	armor = 199, defense = 199,
})
