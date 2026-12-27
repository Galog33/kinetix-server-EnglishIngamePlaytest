monster("Nomad", {
	health = 160, experience = 60, speed = 95,
	outfit = { look = 146, head = 97, body = 39, legs = 40, feet = 3, addons = 3 },
	corpse = 18185,
	mana = 420, summonable = true, convinceable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 310, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Ankrahmun Pharaoh Tombs, Deeper Drefia, Kha'zeel Mountains, Northern Darama Desert, Southern Darama Desert, Yalahar Foreigner Quarter, Yalahar Trade Quarter.",
	},

	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },
	events = { "NomadDeath" },

	says = {
		"We are the true sons of the desert!",
		"I will leave your remains to the vultures!",
		"Your riches will be mine!",
		"We are swift as the wind of the desert!",
	},

	loot = {
		{ "gold coin", chance = 56.25, count = 40 },
		{ "axe", chance = 2.73 },
		{ "mace", chance = 2.12 },
		{ "iron helmet", chance = 0.65 },
		{ "brass armor", chance = 2.35 },
		{ "steel shield", chance = 0.92 },
		{ "nomad parchment", chance = 0.2 },
		{ "potato", chance = 4.84, count = 3 },
		{ "dirty turban", chance = 2.16 },
		{ "rope belt", chance = 6.42 },
	},

	resists = { physical = -10, fire = 20, ice = -10, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 80 } },
		{ element = "physical", damage = 0, chance = 10, radius = 1, effect = "white sound" },
	},

	armor = 15, defense = 15,
})
