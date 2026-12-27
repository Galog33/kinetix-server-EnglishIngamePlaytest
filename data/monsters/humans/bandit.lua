monster("Bandit", {
	health = 245, experience = 65, speed = 90,
	outfit = { look = 129, head = 58, body = 40, legs = 24, feet = 95 },
	corpse = 18050,
	mana = 450, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 223, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Dark Cathedral, Tiquanda Bandit Caves, Outlaw Camp, mountain pass west of Ankrahmun, Tyrsung, Thais Bandit Cave, Formorgar Mines. Also summoned by Gamel.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	says = { "Hand me your purse!", "Your money or your life!" },

	loot = {
		{ "gold coin", chance = 49, count = 30 },
		{ "axe", chance = 29.9 },
		{ "mace", chance = 10.1 },
		{ "chain helmet", chance = 5 },
		{ "iron helmet", chance = 0.52 },
		{ "brass armor", chance = 2.5 },
		{ "brass shield", chance = 16.8 },
		{ "leather legs", chance = 15.5 },
		{ "tomato", chance = 7.63, count = 2 },
	},

	resists = { physical = -10, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 45 } },
	},

	armor = 11, defense = 15, mitigation = 0.43,
})
