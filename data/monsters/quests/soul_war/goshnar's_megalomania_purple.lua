monster("Goshnar's Megalomania Purple", {
	name = "Goshnar's Megalomania",
	description = "Goshnar's Megalomania",
	health = 620000, experience = 0, speed = 250,
	outfit = { look = 1308, addons = 3 },
	race = "undead",
	corpse = 6028,
	reward_boss = true,

	boss = { number = 1969, rank = "nemesis" },

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	steady = 80,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 800, 2500 } },
		{ element = "death", damage = { 1550, 2620 }, chance = 30, length = 8, effect = "death area" },
		{ element = "death", damage = { 1550, 2620 }, chance = 30, length = 8, effect = "black blood" },
		{ element = "death", damage = { 1050, 2020 }, chance = 30, length = 8, spread = 3, effect = "ghost smoke" },
		{ element = "death", damage = { 1050, 2020 }, chance = 30, length = 8, spread = 3, effect = "small clouds" },
		{ element = "death", damage = { 950, 1400 }, chance = 30, radius = 3, effect = "death area", aim = "target" },
		{ frightens = 6, every = 35 },
		{ element = "life drain", damage = { 1000, 1500 }, every = 30, length = 8, effect = "pink spark" },
	},

	armor = 25, defense = 25,
})
