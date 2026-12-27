monster("Metal Gargoyle", {
	health = 2100, experience = 1278, speed = 95,
	outfit = { look = 601 },
	race = "venom",
	corpse = 20976,
	illusionable = true,

	bestiary = {
		number = 1039, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Workshop Quarter, Glooth Factory, Underground Glooth Factory, Abandoned Sewers, Oramond Dungeon (depending on Magistrate votes), Jaccus Maxxens Dungeon.",
	},

	retarget = { every = 2, chance = 5 },
	avoids = { "fire", "energy" },

	says = { "clonk", "*stomp*" },

	loot = {
		{ 3031, count = 200 }, -- gold coin
		{ 21755, chance = 1.49 }, -- bronze gear wheel
		{ 21193, chance = 17.16 }, -- metal jaw
		{ 3035, chance = 43.28, count = 2 }, -- platinum coin
		{ 236, chance = 9.7, count = 2 }, -- strong health potion
		{ 237, chance = 9.7, count = 2 }, -- strong mana potion
		{ 21171, chance = 1.49 }, -- metal bat
		{ 8082, chance = 1.49 }, -- underworld rod
		{ 3051, chance = 2.24 }, -- energy ring
		{ 3052, chance = 0.75 }, -- life ring
		{ 10310, chance = 2.24 }, -- shiny stone
		{ 21169, chance = 1.49 }, -- metal spats
		{ 21168, chance = 1.49 }, -- alloy legs
		{ 8896, chance = 2.99 }, -- slightly rusted armor
	},

	resists = { physical = 15, energy = -10, earth = 100, fire = 10, ice = -5, death = 80 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 84, attack = 50 },
		{ element = "death", damage = { 125, 230 }, chance = 10, length = 8, effect = "yellow energy" },
		{ element = "life drain", damage = { 85, 150 }, chance = 9, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ "metal gargoyle curse", chance = 13 },
	},

	armor = 60, defense = 42, mitigation = 1.57,
})
