monster("An Astral Glyph", {
	description = "an astral glyph",
	health = 300000, experience = 0, speed = 235,
	outfit = { item = 24225 },
	race = "venom",
	reward_boss = true, pushes_items = false,

	retarget = false,
	events = { "ForgottenKnowledgeBossDeath", "AstralGlyphDeath" },

	resists = { physical = 40, energy = 20, earth = 40, fire = 35, ice = 40, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 780 } },
		{ "melee", skill = 90, attack = 100 },
		{ element = "energy", damage = { 200, 800 }, chance = 25, radius = 3, effect = "blocked hit" },
		{ element = "mana drain", damage = { 200, 800 }, chance = 25, radius = 5, effect = "blue magic" },
	},

	armor = 50, defense = 50,
})
