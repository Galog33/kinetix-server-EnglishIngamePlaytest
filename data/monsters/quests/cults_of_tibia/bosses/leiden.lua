monster("Leiden", {
	description = "Leiden",
	health = 30000, experience = 0, speed = 120,
	outfit = { look = 988 },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "LeidenHeal" },

	says = { "Bring me the pain! Make me suffer!" },

	reflects = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 35, defense = 50,

	summons = {
		most = 2,
		{ "Barkless Fanatic", chance = 20, most = 1 },
		{ "Barkless Fanatic", chance = 30, most = 1 },
	},
})
