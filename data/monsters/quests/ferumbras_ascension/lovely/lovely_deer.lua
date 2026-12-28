monster("Lovely Deer", {
	name = "Lonely Deer",
	health = 25, experience = 0, speed = 98,
	outfit = { look = 31 },
	corpse = 5970,
	mana = 260, pushes_items = false, pushes_creatures = false,

	retarget = false,

	loot = {
		{ 10297, chance = 0.85 }, -- antlers
		{ 3577, chance = 79.55, count = 4 }, -- meat
		{ 3582, chance = 51.33, count = 2 }, -- ham
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 2 },
	},

	armor = 2, defense = 2,
})
