monster("Mornenion", {
	description = "Mornenion",
	health = 190, experience = 115, speed = 110,
	outfit = { look = 64 },
	corpse = 6012,
	pushes_creatures = false,

	boss = { number = 765, rank = "nemesis" },

	prefers = { nearest = 100 },
	distance = 4,

	says = {
		"Come on, you don't really need this. Just let me go.",
		"Let us leave safely and maybe we'll give you a few coins.",
		"That cowardish dwarven bank keeper ran when he saw the three of us.",
		"You humans have enough to spare. We live in poverty.",
	},

	loot = {
		{ "bag with stolen gold" },
		{ "platinum coin", chance = 75, count = 100 },
	},

	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "physical", damage = { 0, 80 }, chance = 15, range = 7, missile = "arrow" },
	},

	armor = 7, defense = 10, mitigation = 0.46,
	defenses = {
		{ heals = { 25, 35 }, every = 5, chance = 7, effect = "blue magic" },
	},
})
