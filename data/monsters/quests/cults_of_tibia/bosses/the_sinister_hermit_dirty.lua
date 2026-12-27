monster("The Sinister Hermit Dirty", {
	name = "The Sinister Hermit",
	description = "The Sinister Hermit",
	health = 30000, experience = 0, speed = 125,
	outfit = { look = 153, body = 97, legs = 79, feet = 9, addons = 3 },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility", "bleeding" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 120, 488 }, chance = 25, length = 7, spread = 8, effect = "small plants" },
	},

	armor = 35, defense = 50,
	defenses = {
		{ heals = { 0, 800 }, chance = 20, effect = "red magic" },
		{ "shock head skill reducer 2", chance = 30 },
	},

	summons = {
		most = 4,
		{ "Vermin Swarm", every = 20 },
	},
})
