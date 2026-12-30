monster("Metal Gargoyle", {
	health = 2100, experience = 1470, speed = 95,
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
		{ 3035, chance = 43.28, count = 2 }, -- platinum coin
		{ 21193, chance = 17.16 }, -- metal jaw
		{ 236, chance = 9.7, count = 2 }, -- strong health potion
		{ 237, chance = 9.7, count = 2 }, -- strong mana potion
		{ 21169, chance = 3 }, -- metal spats
		{ 8896, chance = 2.99 }, -- slightly rusted armor
		{ 21755, chance = 2.56 }, -- bronze gear wheel
		{ 10310, chance = 1.4 }, -- shiny stone
		{ 21168, chance = 1.03 }, -- alloy legs
		{ 21171, chance = 0.949 }, -- metal bat
		{ 8082, chance = 0.855 }, -- underworld rod
		{ 3052, chance = 0.75 }, -- life ring
		{ "iron ore", chance = 0.513 },
		{ 3051, chance = 0.497 }, -- energy ring
	},

	resists = { physical = 15, energy = -10, earth = 100, fire = 10, ice = -5, death = 80 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 84, attack = 50 },
		{ element = "death", damage = { 125, 230 }, chance = 10, length = 8, effect = "yellow energy" },
		{ element = "life drain", damage = { 85, 150 }, chance = 9, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ "metal gargoyle curse", chance = 13 },
	},

	armor = 61, defense = 42, mitigation = 2.49,
})
