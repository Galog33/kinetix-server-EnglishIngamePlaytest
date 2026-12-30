monster("Smuggler Baron Silvertoe", {
	description = "Smuggler Baron Silvertoe",
	health = 280, experience = 170, speed = 100,
	outfit = { look = 134, head = 57, legs = 77, feet = 95 },
	corpse = 18225,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 436, rank = "nemesis" },

	flees_below = 15,

	says = {
		"I will make your death look like an accident!",
		"You should not have interferred with my business!",
		"Bribes are expensive, murder ist cheap!",
		"I see some profit in your death!",
		"I expect you to die!",
	},

	loot = {
		{ 3031, chance = 80, count = 30 }, -- gold coin
		{ "meat", chance = 25, count = 2 }, -- ASSUMED(15.40): the chance
		{ 3294, chance = 10 }, -- short sword
		{ "mace", chance = 4.8 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ element = "physical", damage = { 0, 40 }, chance = 15, range = 7, missile = "throwing knife" },
	},

	armor = 15, defense = 15,
	defenses = {
		{ heals = { 10, 50 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Wild Warrior", chance = 20 },
	},
})
