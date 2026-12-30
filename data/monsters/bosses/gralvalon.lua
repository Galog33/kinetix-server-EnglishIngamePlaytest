-- ASSUMED(15.40): how it attacks, its speed, armor, like the Hellhunter Inferniarch.
monster("Gralvalon", {
	description = "Gralvalon",
	health = 33000, experience = 24000, speed = 175,
	outfit = { look = 1793, addons = 1 },
	race = "fire",
	corpse = 49994,
	prey = false,

	boss = { number = 2606, rank = "bane" },

	loot = {
		{ "platinum coin", chance = 86 }, -- ASSUMED(15.40): the chance
		{ 7364, chance = 9.6 }, -- sniper arrow. ASSUMED(15.40): the chance
		{ "onyx arrow", chance = 9.4 }, -- ASSUMED(15.40): the chance
		{ "assassin star", chance = 9.1 }, -- ASSUMED(15.40): the chance
		{ "small amethyst", chance = 8.8 }, -- ASSUMED(15.40): the chance
		{ "cyan crystal fragment", chance = 6 }, -- ASSUMED(15.40): the chance
		{ "white gem", chance = 6 }, -- ASSUMED(15.40): the chance
		{ "opal", chance = 3.4 }, -- ASSUMED(15.40): the chance
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ "dark helmet", chance = 1.4 }, -- ASSUMED(15.40): the chance
		{ 49892, chance = 1 }, -- skin of gralvalon. ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = 15, earth = -15, fire = -5, ice = 5, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "death", damage = { 336, 400 }, chance = 15, range = 4, effect = "death area", missile = "bolt" },
	},

	armor = 73, defense = 73, mitigation = 3.5,
})
