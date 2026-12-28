monster("Lovely Scorpion", {
	name = "Lonely Scorpion",
	health = 45, experience = 45, speed = 75,
	outfit = { look = 43 },
	race = "venom",
	corpse = 5988,
	mana = 310, pushes_items = false, pushes_creatures = false,

	retarget = { every = 2, chance = 10 },
	flees_below = 5,

	loot = {
		{ 9651, chance = 4.97 }, -- scorpion tail
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 30, attack = 25, over_time = { condition = "poison", total = 350, every = 4 } },
	},

	armor = 14, defense = 5,
})
