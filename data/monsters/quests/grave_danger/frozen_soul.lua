monster("Frozen Soul", {
	health = 2000, experience = 0, speed = 160,
	outfit = { look = 560 },
	race = "undead",

	retarget = false,
	prefers = { nearest = 100 },
	distance = 4,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "ice", damage = { 225, 400 }, chance = 35, range = 5, effect = "ice area", missile = "ice" },
		{ element = "life drain", damage = { 175, 350 }, every = 3.5, chance = 25, range = 5, effect = "red magic", missile = "explosion" },
	},

	armor = 10, defense = 10,
})
