monster("Robby the Reckless", {
	description = "Robby the Reckless",
	health = 155, experience = 110, speed = 110,
	outfit = { look = 129, head = 96, body = 132, legs = 118, feet = 114, addons = 1 },
	corpse = 18217,
	pushes_creatures = false,

	boss = { number = 764, rank = "nemesis" },

	retarget = { every = 4, chance = 5 },

	says = {
		"Banks are meant to be robbed. It's my job!",
		"That bank chick was trembling in fear. I love it!",
		"You won't get this gold!",
		"This is MY gold now!",
	},

	loot = {
		{ 3035, count = 85 }, -- platinum coin
		{ 13429 }, -- bag with stolen gold
	},

	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
	},

	armor = 25, defense = 25,
})
