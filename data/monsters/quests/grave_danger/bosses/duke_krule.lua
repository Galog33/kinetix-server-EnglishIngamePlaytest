monster("Duke Krule", {
	description = "Duke Krule",
	health = 75000, experience = 55000, speed = 125,
	outfit = { look = 1221, head = 8, body = 8, legs = 19, feet = 79, addons = 3 },
	race = "venom",
	corpse = 31599,
	reward_boss = true,

	boss = { number = 1758, rank = "archfoe" },

	prefers = { nearest = 100 },
	events = { "grave_danger_death" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "crystal coin", chance = 50, count = 2 },
		{ "supreme health potion", chance = 35, count = 6 },
		{ "ultimate mana potion", chance = 32, count = 20 },
		{ "ultimate spirit potion", chance = 32, count = 20 },
		{ "bullseye potion", chance = 12, count = 10 },
		{ "mastermind potion", chance = 12, count = 10 },
		{ "berserk potion", chance = 12, count = 10 },
		{ "piece of draconian steel", chance = 9, count = 3 },
		{ "green gem", chance = 12, count = 2 },
		{ "silver token", chance = 9.5, count = 2 },
		{ "blue gem", chance = 11 },
		{ "crusader helmet", chance = 6.4 },
		{ "gold ingot", chance = 10 },
		{ 3039, chance = 11 }, -- red gem
		{ "terra hood", chance = 7.8 },
		{ "yellow gem", chance = 9.5 },
		{ "young lich worm", chance = 5.8 },
		{ "bear skin", chance = 1.8 },
		{ "noble amulet", chance = 1.1 },
		{ "rotten heart", chance = 1.7 },
		{ "terra helmet", chance = 0.7 },
		{ "final judgement", chance = 0.46 },
	},

	resists = { energy = 5, earth = 20, fire = -15, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "physical", damage = { 700, 1200 }, every = 3.5, chance = 37, length = 7, effect = "blocked hit" },
		{ element = "physical", damage = { 400, 1000 }, every = 2.5, chance = 20, length = 7, effect = "blocked hit" },
		{ element = "fire", damage = { 300, 500 }, every = 4.2, chance = 40, radius = 9, effect = "burning" },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 150, 350 }, chance = 14, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Soul Scourge", chance = 20 },
	},
})
