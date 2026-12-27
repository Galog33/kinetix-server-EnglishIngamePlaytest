monster("Stone Golem", {
	health = 270, experience = 160, speed = 90,
	outfit = { look = 67 },
	race = "undead",
	corpse = 6005,
	mana = 590, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 67, class = "construct", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Maze of Lost Souls, in and around Ashta daramai, Formorgar Mines, Mad Technomancer room, Dark Cathedral, Demona, Goroma, Tarpit Tomb, Peninsula Tomb, Deeper Banuta, Forbidden Lands, Beregar Mines, Farmine Mines, Drillworm Caves, 2 caves on Hrodmir, Orc Fortress (single spawn) and Medusa Tower.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	loot = {
		{ "small stone", chance = 13.89, count = 4 },
		{ 3007, chance = 0.12 }, -- crystal ring
		{ "gold coin", chance = 90, count = 40 },
		{ 3039, chance = 0.03 }, -- red gem
		{ 3050, chance = 5.07 }, -- power ring
		{ "carlin sword", chance = 2.5 },
		{ "iron ore", chance = 1.98 },
		{ "ancient stone", chance = 1.02 },
		{ "shiny stone", chance = 0.76 },
		{ "sulphurous stone", chance = 10.37 },
		{ "piece of marble rock", chance = 0.38 },
		{ 12600, chance = 0.55 }, -- coal
	},

	resists = { physical = 10, energy = 15, earth = 100, fire = 20, drown = 100, ice = -10, death = 20 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
	},

	armor = 30, defense = 20, mitigation = 0.64,
})
