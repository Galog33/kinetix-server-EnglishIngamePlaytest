-- ASSUMED(15.40): how it attacks, its speed, armor, like the Spellreaper Inferniarch.
monster("Twisterror", {
	description = "Twisterror",
	health = 35000, experience = 25000, speed = 180,
	outfit = { look = 1792, addons = 1 },
	race = "fire",
	corpse = 49990,
	prey = false,

	boss = { number = 2605, rank = "bane" },

	loot = {
		{ 49891, chance = 1 }, -- skin of twisterror. ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = 100, earth = -15, fire = -5, ice = 10, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "energy", damage = { 231, 695 }, chance = 20, range = 4, effect = "energy hit", missile = "energy" },
	},

	armor = 74, defense = 74, mitigation = 3.4,
})
