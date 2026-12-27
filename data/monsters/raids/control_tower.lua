monster("Control Tower", {
	health = 7500, experience = 3000, speed = 0,
	outfit = { item = 20894 },
	race = "venom",
	corpse = 21940,
	pushes_creatures = false, hides_health = true,

	retarget = false,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3035, count = 5 }, -- platinum coin
		{ 238, chance = 14.285 }, -- great mana potion
		{ 239, chance = 14.285 }, -- great health potion
	},

	resists = { energy = 55, earth = 55, fire = 55, holy = 55 },
	immune = { "paralysis", "invisibility" },

	armor = 10, defense = 10,
})
