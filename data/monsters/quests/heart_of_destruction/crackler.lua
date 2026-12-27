monster("Crackler", {
	health = 15000, experience = 0, speed = 150,
	outfit = { look = 293 },
	race = "venom",
	pushes_creatures = false,

	retarget = { every = 4, chance = 15 },
	distance = 3,
	events = { "CracklerTransform" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 300 } },
		{ element = "energy", damage = { 100, 300 }, chance = 20, range = 4, radius = 2, effect = "energy hit", missile = "energy ball", aim = "target" },
		{ element = "energy", damage = { 100, 300 }, chance = 20, range = 4, effect = "yellow energy", missile = "energy" },
		-- energy damage
		{ over_time = { condition = "energy", total = { 400, 800 }, every = 2 }, chance = 15, radius = 5, effect = "blocked hit" },
	},

	armor = 50, defense = 50,
	defenses = {
		{ heals = { 100, 300 }, chance = 12, effect = "blue magic" },
	},
})
