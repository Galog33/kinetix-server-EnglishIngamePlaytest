monster("Solid Frozen Horror", {
	description = "solid frozen horror",
	health = 70000, experience = 0, speed = 120,
	outfit = { look = 261 },
	race = "undead",
	corpse = 7282,
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 2, chance = 5 },

	says = { "Chrrrrrk! Chrrrk!" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 677 } },
		{ "melee", skill = 100, attack = 60 },
		{ "hirintror freeze", chance = 15 },
		{ element = "ice", damage = { 0, 268 }, chance = 15, range = 7, radius = 3, effect = "blocked hit", missile = "ice", aim = "target" },
		{ "ice golem paralyze", chance = 11 },
		{ "hirintror skill reducer", chance = 10 },
	},

	armor = 60, defense = 60,
	defenses = {
		{ heals = 0, chance = 20, radius = 7, effect = "blocked hit" },
	},
})
