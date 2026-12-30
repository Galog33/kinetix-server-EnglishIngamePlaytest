-- ASSUMED(15.40): how often each attack comes, its speed.
monster("Herald of Fire", {
	description = "Herald of Fire",
	health = 900, experience = 1350, speed = 80,
	outfit = { look = 1931 },
	race = "fire",
	prey = false,

	boss = { number = 2790, rank = "bane" },

	avoids = { "fire", "energy", "poison" },

	says = {
		"ASH AND EMBER PROTECT ME!!!",
		"I will burn you to a crisp!",
		"BUUUUUURN!!!!",
		"THERE IS NO ESCAPING!!!",
		"You're nothing to me!",
		"Let me show you what real power feels like!",
	},

	loot = {
		{ "platinum coin", chance = 86 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80, count = 100 }, -- ASSUMED(15.40): the chance
		{ 52964, chance = 30 }, -- charred mask. ASSUMED(15.40): the chance
		{ "pair of monk fists", chance = 12 }, -- ASSUMED(15.40): the chance
		{ "lesser proficiency catalyst", chance = 12 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.4 }, -- ASSUMED(15.40): the chance
		{ "infernoid ember", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "mana potion", chance = 5.3, count = { 5, 5 } }, -- ASSUMED(15.40): the chance
		{ "battle axe", chance = 5.2 }, -- ASSUMED(15.40): the chance
		{ "battle hammer", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "ratana", chance = 4.6 }, -- ASSUMED(15.40): the chance
		{ "moonlight rod", chance = 3.5 }, -- ASSUMED(15.40): the chance
		{ "wand of dragonbreath", chance = 2 }, -- ASSUMED(15.40): the chance
		{ "health potion", chance = 2, count = { 5, 5 } }, -- ASSUMED(15.40): the chance
		{ 12600, chance = 1.1 }, -- coal. ASSUMED(15.40): the chance
		{ "elvish bow", chance = 0.15 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -10, energy = -5, earth = 10, fire = 30, ice = -10, holy = -10, death = 5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "fire", damage = { 5, 25 }, chance = 18, length = 5, effect = "fire area" },
	},

	armor = 5, defense = 5, mitigation = 0.32,
	defenses = {
		{ heals = { 5, 20 }, chance = 15, effect = "blue magic" },
	},
})
