monster("Lovely Polar Bear", {
	name = "Lonely Polar Bear",
	health = 85, experience = 28, speed = 78,
	outfit = { look = 42 },
	corpse = 5987,
	mana = 315, pushes_items = false, pushes_creatures = false,

	retarget = false,
	flees_below = 5,

	says = { "Grrrrrr" },
	shouts = { "GROARRR!" },

	loot = {
		{ 9650, chance = 0.93 }, -- polar bear paw
		{ 3582, chance = 50.76, count = 2 }, -- ham
		{ 3577, chance = 51.08, count = 4 }, -- meat
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 30 },
	},

	armor = 7, defense = 10,
})
