monster("Nomad Female", {
	name = "Nomad",
	health = 160, experience = 60, speed = 95,
	outfit = { look = 150, head = 96, body = 39, legs = 40, feet = 3, addons = 3 },
	corpse = 18181,
	pushes_items = false, mana = 420, convinceable = true, pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 777, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Drefia, Ankrahmun.",
	},

	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = {
		"I will leave your remains to the vultures!",
		"We are the true sons of the desert!",
		"We are swift as the wind of the desert!",
		"Your riches will be mine!",
	},

	loot = {
		{ 3031, chance = 56, count = 40 }, -- gold coin
		{ 11492, chance = 6.42 }, -- rope belt
		{ 8010, chance = 4.84, count = 3 }, -- potato
		{ 3274, chance = 2.73 }, -- axe
		{ 3359, chance = 2.35 }, -- brass armor
		{ 3286, chance = 2.15 }, -- mace
		{ 11456, chance = 2.14 }, -- dirty turban
		{ 3409, chance = 0.9 }, -- steel shield
		{ 3353, chance = 0.66 }, -- iron helmet
		{ 7533, chance = 0.21 }, -- nomad parchment
	},

	resists = { physical = -10, fire = 20, ice = -10, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 80 } },
		{ element = "physical", damage = 0, chance = 10, radius = 1, effect = "white sound" },
	},

	armor = 6, defense = 15, mitigation = 0.64,
})
