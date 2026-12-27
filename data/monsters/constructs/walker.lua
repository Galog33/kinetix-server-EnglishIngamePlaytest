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
		{ 21198, chance = 3.548 }, -- metal toe
		{ 21170, chance = 1.49 }, -- gearwheel chain
		{ 3031, count = 200 }, -- gold coin
		{ 3035, chance = 51.61, count = 3 }, -- platinum coin
		{ 9057, chance = 16.13, count = 3 }, -- small topaz
		{ 3032, chance = 6.45, count = 2 }, -- small emerald
		{ 7642, chance = 3.23 }, -- great spirit potion
		{ 239, chance = 3.23 }, -- great health potion
		{ 238, chance = 2.3 }, -- great mana potion
		{ 21169, chance = 1.78 }, -- metal spats
		{ 3554, chance = 0.45 }, -- steel boots
	},

	resists = { physical = 5, earth = 50, fire = 35, ice = 5, holy = 40, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 50 },
		{ "walker skill reducer", chance = 21 },
		{ element = "fire", damage = { 125, 245 }, chance = 17, length = 8, effect = "explosion hit" },
	},

	armor = 47, defense = 45, mitigation = 1.62,
})
