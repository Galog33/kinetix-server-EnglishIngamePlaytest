monster("Frozen Man", {
	health = 100, experience = 0, speed = 0,
	outfit = { item = 7311 },
	race = "undead",
	pushes_items = false, pushes_creatures = false,

	retarget = false,
	flees_below = 15,

	says = { "Seeet the eeegg on fiiireee!", "Slooow the Hooorrorrrr!" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 1, defense = 1,
})
