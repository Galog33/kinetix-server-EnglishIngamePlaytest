monster("Jesse the Wicked", {
	description = "Jesse the Wicked",
	health = 280, experience = 180, speed = 110,
	outfit = { look = 134, head = 95, body = 95, legs = 95, feet = 113, addons = 3 },
	corpse = 18153,
	pushes_creatures = false,

	boss = { number = 763, rank = "nemesis" },

	retarget = { every = 4, chance = 5 },

	says = {
		"That banker never saw it coming!",
		"You will not take this gold from me!",
		"Kill him, men!",
		"Take from the rich, keep it for yourself. That's my motto.",
	},
	shouts = { "KEEP YOUR HANDS OFF THAT BAG!" },

	loot = {
		{ "platinum coin", count = 99 },
		{ "bag with stolen gold" },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 25, defense = 25,
})
