-- ASSUMED(15.40): the attacks, the defenses and the loot besides the midnight shard
monster("Midnight Warrior", {
	health = 1000, experience = 750, speed = 120,
	outfit = { look = 268, head = 95, body = 95, legs = 95, feet = 95, addons = 1 },
	corpse = 18174,
	prey = false,

	bestiary = {
		number = 585, class = "human", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Plains of Havoc around the Lightbringers basin.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "I am a champion of darkness and you are nothing!", "Victory will be ours!", "Death to the enemies of darkness!" },

	loot = {
		{ "gold coin", chance = 80, count = 100 },
		{ "midnight shard", chance = 6.62 },
	},

	resists = { energy = 20, earth = 100, fire = -10, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
	},

	armor = 30, defense = 35, mitigation = 1.44,
})
