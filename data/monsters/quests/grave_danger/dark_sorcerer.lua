monster("Dark Sorcerer", {
	-- ASSUMED(15.40): as much as the Dark Merudri.
	health = 6500, experience = 0, speed = 125,
	outfit = { look = 130, head = 95, body = 95, legs = 95, feet = 95, addons = 3 },
	corpse = 31206,

	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 0, 200 }, chance = 20, range = 7 },
	},

	armor = 40, defense = 40,
})
