monster("Voidshard", {
	health = 3500, experience = 0, speed = 100,
	outfit = { look = 878 },
	race = "venom",
	corpse = 23553,

	resists = { physical = 5, energy = 5, earth = 5, fire = 5, ice = 5, holy = 5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "energy", damage = { 168, 400 }, chance = 20, range = 6, radius = 4, effect = "purple energy", missile = "energy", aim = "target" },
		{ "energy strike", damage = { 50, 180 }, chance = 30, range = 1 },
		-- energy damage
		{ every = 1, chance = 15, radius = 3, effect = "yellow energy" }, -- it only shows; the file of Canary has a condition without damage
	},

	armor = 40, defense = 40,
})
