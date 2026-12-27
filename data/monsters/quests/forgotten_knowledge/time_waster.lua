monster("Time Waster", {
	health = 1000, experience = 0, speed = 50,
	outfit = { item = 23729 },
	race = "undead",

	retarget = { every = 5, chance = 8 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 100, attack = 100 },
		{ element = "life drain", damage = { 40, 60 }, chance = 17, range = 7, effect = "yalahari ghost", missile = "sudden death" },
		{ "white shade paralyze", chance = 18 },
	},

	armor = 10, defense = 10,
})
