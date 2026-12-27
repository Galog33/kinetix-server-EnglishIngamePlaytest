monster("Damned Soul", {
	health = 800, experience = 300, speed = 190,
	outfit = { look = 232 },
	race = "undead",
	corpse = 22698,

	retarget = { every = 2, chance = 4 },
	flees_below = 800,

	says = { "Forgive Meeeee!", "Mouuuurn meeee!", "Help meee!" },

	resists = { earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 25, defense = 35,
})
