monster("Crazed Beggar", {
	health = 100, experience = 35, speed = 77,
	outfit = { look = 153, head = 40, body = 19, legs = 21, feet = 97, addons = 3 },
	corpse = 18070,
	mana = 300, summonable = true, convinceable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 525, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Factory, Foreigner, and Trade Quarters in Yalahar.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10, steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Hehehe!",
		"Raahhh!",
		"You are one of THEM! Die!",
		"Wanna buy roses??",
		"Make it stop!",
		"They're coming! They're coming!",
		"Gimme money!",
	},

	loot = {
		{ "gold coin", chance = 99, count = 9 },
		{ 3122, chance = 55, count = 2 }, -- dirty cape
		{ "roll", chance = 22.5 },
		{ "wooden spoon", chance = 9.75 },
		{ "meat", chance = 9.5 },
		{ "wooden hammer", chance = 6.5 },
		{ "red rose", chance = 4.7 },
		{ 3473, chance = 4.27 }, -- rolling pin
		{ "small blue pillow", chance = 0.42 },
		{ "sling herb", chance = 0.42 },
		{ "rum flask", chance = 0.42 },
		{ 2950, chance = 0.36 }, -- lute
		{ 6091, chance = 0.3 }, -- very noble-looking watch
		{ 3097, chance = 0.12 }, -- dwarven ring
		{ 8894, chance = 0.08 }, -- heavily rusted armor
	},

	resists = { physical = 5, energy = 20, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
	},

	armor = 4, defense = 15, mitigation = 0.32,
})
