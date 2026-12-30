monster("Icicle", {
	health = 8200, experience = 0, speed = 0,
	outfit = { look = 904 },
	race = "undead",
	corpse = 3138,
	pushes_items = false,

	retarget = false,
	prefers = { nearest = 100 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 219 } },
		{ element = "physical", damage = 0, chance = 20, radius = 4, effect = "blue magic", aim = "target" }, --[[Blue Sparkles Effect|Large Blue Sparkles area spell]]
	},

	armor = 199, defense = 199, mitigation = 0.8,
	defenses = {
		{ "icicle heal", chance = 60 },
	},
})
