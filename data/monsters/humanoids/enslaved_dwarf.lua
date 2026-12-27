monster("Enslaved Dwarf", {
	health = 3800, experience = 2700, speed = 135,
	outfit = { look = 494 },
	corpse = 16063,
	prey = false,

	bestiary = {
		number = 886, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Caves of the Lost and Lower Spike.",
	},

	steady = 70,
	avoids = { "energy", "poison" },

	says = { "Bark!", "Blood!" },

	loot = {
		{ "gold coin", chance = 50, count = 99 },
		{ "gold coin", chance = 50, count = 50 },
		{ "small emerald", chance = 10.29, count = 2 },
		{ "small amethyst", chance = 10.68, count = 2 },
		{ "platinum coin", count = 6 },
		{ 3092, chance = 1.55 }, -- axe ring
		{ "war hammer", chance = 5.05 },
		{ "warrior helmet", chance = 0.58 },
		{ "guardian shield", chance = 2.3 },
		{ "tower shield", chance = 0.19 },
		{ "ancient shield", chance = 3.69 },
		{ "brown mushroom", chance = 15.15, count = 2 },
		{ "iron ore", chance = 11.07 },
		{ "titan axe", chance = 1.17 },
		{ "sapphire hammer", chance = 0.08 },
		{ "spiked squelcher", chance = 0.08 },
		{ "glorious axe", chance = 1.94 },
		{ "great mana potion", chance = 6.66, count = 2 },
		{ "great health potion", chance = 7.96 },
		{ "shiny stone", chance = 4.66 },
		{ 12600, chance = 0.78 }, -- coal
		{ "green crystal shard", chance = 1.75 },
		{ "green crystal splinter", chance = 3.11 },
		{ "brown crystal splinter", chance = 5.63, count = 2 },
		{ "red crystal fragment", chance = 3.69 },
		{ "drill bolt", chance = 3.69, count = 5 },
	},

	resists = { physical = -3, energy = 5, earth = 30, fire = 100, ice = 10, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 501 } },
		{ element = "physical", damage = { 0, 340 }, chance = 15, range = 7, missile = "large rock" },
		{ element = "physical", damage = { 0, 250 }, chance = 10, range = 7, radius = 3, effect = "explosion hit", missile = "explosion", aim = "target" },
		{ drunk = 6, chance = 20, radius = 5, effect = "blocked hit" },
		{ "enslaved dwarf skill reducer 1", chance = 5 },
		{ "enslaved dwarf skill reducer 2", chance = 5 },
	},

	armor = 60, defense = 30, mitigation = 1.88,
	defenses = {
		{ heals = { 396, 478 }, chance = 10, effect = "green magic" },
	},
})
