monster("Walker", {
	health = 3000, experience = 2200, speed = 150,
	outfit = { look = 605 },
	race = "venom",
	corpse = 20972,
	prey = false,

	bestiary = {
		number = 1043, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "A few spawns in the Underground Glooth Factory, Glooth Factory, and Rathleton Sewers.",
	},

	retarget = { every = 2, chance = 5 },
	avoids = { "energy" },

	says = { "*clop clop*", "*slosh*" },

	loot = {
		{ 3031, count = 200 }, -- gold coin
		{ 3035, chance = 51.61, count = 3 }, -- platinum coin
		{ 21198, chance = 20.7 }, -- metal toe
		{ 9057, chance = 10.3, count = 6 }, -- small topaz
		{ 239, chance = 7.72 }, -- great health potion
		{ 7642, chance = 7.17 }, -- great spirit potion
		{ "small amethyst", chance = 5.13, count = 3 },
		{ 3032, chance = 4.34, count = 3 }, -- small emerald
		{ 21169, chance = 3.41 }, -- metal spats
		{ 21170, chance = 1.49 }, -- gearwheel chain
		{ "crystal mace", chance = 0.612 },
		{ 3554, chance = 0.45 }, -- steel boots
	},

	resists = { physical = 5, earth = 50, fire = 35, ice = 5, holy = 40, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 50 },
		{ "walker skill reducer", chance = 21 },
		{ element = "fire", damage = { 125, 245 }, chance = 17, length = 8, effect = "explosion hit" },
	},

	armor = 47, defense = 45, mitigation = 2.58,
})
