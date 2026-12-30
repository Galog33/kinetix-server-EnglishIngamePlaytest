monster("Minotaur Poacher", {
	health = 160, experience = 55, speed = 80,
	outfit = { look = 24 },
	corpse = 5982,
	mana = 390, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	prefers = { nearest = 100 },
	distance = 4, flees_below = 10,

	loot = {
		{ "gold coin", count = 28 },
		{ "bolt", chance = 60.66, count = 18 },
		{ "piercing bolt", chance = 60.66, count = 4 },
		{ "broken crossbow", chance = 19.4 },
		{ "chain armor", chance = 9.84 },
		{ "studded armor", chance = 4.92 },
		{ "meat", chance = 3.28 },
		{ "minotaur leather", chance = 1.4 },
		{ "crossbow", chance = 0.71 },
		{ "minotaur horn", chance = 0.71 },
	},

	resists = { energy = 20, earth = 20, fire = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ element = "physical", damage = { 0, 20 }, chance = 40, range = 7, missile = "bolt" },
	},

	armor = 6, defense = 5, mitigation = 0.48,
})
