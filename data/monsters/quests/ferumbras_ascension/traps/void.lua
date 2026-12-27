monster("Void", {
	description = "void",
	health = 2000, experience = 320, speed = 0,
	outfit = { item = 470 },
	race = "undead",
	pushes_items = false, pushes_creatures = false, hides_health = true,

	retarget = { every = 5, chance = 8 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	armor = 10, defense = 5,

	summons = {
		most = 10,
		{ "Enthralled Demon", chance = 25 },
	},
})
