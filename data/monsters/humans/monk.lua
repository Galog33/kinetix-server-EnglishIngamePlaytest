monster("Monk", {
	health = 240, experience = 200, speed = 120,
	outfit = { look = 57 },
	corpse = 18090,
	mana = 600, summonable = true, illusionable = true,

	bestiary = {
		number = 57, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Edron Hero Cave, Triangle Tower near Thais, Maze of Lost Souls, Deeper Dark Cathedral, Isle of the Kings, Trade Quarter.",
	},

	prefers = { nearest = 70, weakest = 20, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	says = { "Repent Heretic!", "A prayer to the almighty one!", "I will punish the sinners!" },

	loot = {
		{ 2815, chance = 2 }, -- scroll
		{ "brown flask", chance = 0.82 },
		{ 2914, chance = 0.88 }, -- lamp
		{ "gold coin", chance = 15, count = 18 },
		{ 3050, chance = 0.1 }, -- power ring
		{ "life crystal", chance = 1.002 },
		{ "ankh", chance = 2.24 },
		{ 3289, chance = 0.44 }, -- staff
		{ "sandals", chance = 0.71 },
		{ "bread", chance = 20 },
		{ "book of prayers", chance = 4.93 },
		{ "rope belt", chance = 2.95 },
		{ "safety pin", chance = 1.001 },
	},

	resists = { physical = -5, holy = 50, death = 50 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
	},

	armor = 25, defense = 30, mitigation = 1.37,
	defenses = {
		{ heals = { 30, 50 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
