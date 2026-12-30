-- ASSUMED(15.40): how it attacks, its speed, armor, like the Zevelon Duskbringer.
monster("Shadow of Lersatio", {
	description = "Shadow of Lersatio",
	health = 600, experience = 0, speed = 155,
	outfit = { look = 287, addons = 2 },
	race = "undead",
	prey = false,

	resists = { physical = 50, earth = 100, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "life drain", damage = { 50, 100 }, chance = 12, range = 7, effect = "blood", missile = "sudden death" },
	},

	armor = 30, defense = 30,
})
