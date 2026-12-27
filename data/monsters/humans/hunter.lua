monster("Hunter", {
	health = 150, experience = 150, speed = 105,
	outfit = { look = 129, head = 95, body = 116, legs = 120, feet = 115 },
	corpse = 18138,
	mana = 530, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 11, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "North of Mount Sternum, Plains of Havoc, Outlaw Camp, Dark Cathedral, Femor Hills, Maze of Lost Souls, north of the Amazon Camp, at the entrance and in the Hero Cave, a castle tower at Elvenbane, Trade Quarter, Smuggler camp on Tyrsung, Formorgar Mines.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Guess who we are hunting!", "Guess who we're hunting, hahaha!", "Bullseye!", "You'll make a nice trophy!" },

	loot = {
		{ 2920, chance = 3.3 }, -- torch
		{ "small ruby", chance = 0.15 },
		{ "dragon necklace", chance = 3 },
		{ "bow", chance = 5.77 },
		{ "brass helmet", chance = 5.05 },
		{ "brass armor", chance = 5.07 },
		{ "arrow", chance = 82, count = 22 },
		{ "poison arrow", chance = 4.5, count = 4 },
		{ 3449, chance = 5.36, count = 3 }, -- burst arrow
		{ "orange", chance = 20.3, count = 2 },
		{ "roll", chance = 11.37, count = 2 },
		{ "sniper gloves", chance = 0.54 },
		{ "slingshot", chance = 0.12 },
		{ 7394, chance = 0.19 }, -- wolf trophy
		{ 7397, chance = 0.52 }, -- deer trophy
		{ 7400, chance = 0.07 }, -- lion trophy
		{ "hunter's quiver", chance = 10.24 },
	},

	resists = { physical = -5, holy = 20 },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "physical", damage = { 0, 100 }, chance = 50, range = 7, missile = "arrow" },
	},

	armor = 8, defense = 15, mitigation = 0.25,
})
