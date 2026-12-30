-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Lizard Executioner", {
	health = 74, experience = 90, speed = 82,
	outfit = { look = 1929, head = 114, body = 57, legs = 75, feet = 75 },
	corpse = 53094,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2784, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Hidden Lizard Temple and east Trapwood.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "Zztab Zztab!", "Zzzzz!" },

	loot = {
		{ 3031, chance = 60.84, count = 25 }, -- gold coin
		{ "health potion", chance = 20.59 },
		{ "lizard tail", chance = 5.18 },
		{ "lizard leather", chance = 1.25 },
		{ "salamander shield", chance = 1.1 },
		{ "hatchet", chance = 1.06 },
		{ "lizard scale", chance = 0.96 },
		{ "templar scytheblade", chance = 0.96 },
		{ "mace", chance = 0.86 },
	},

	resists = { earth = 20, fire = -10, holy = -10 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "earth", damage = { 6, 25 }, chance = 15, range = 1, effect = "poison hit" },
	},

	armor = 3, defense = 5, mitigation = 0.16,
})
