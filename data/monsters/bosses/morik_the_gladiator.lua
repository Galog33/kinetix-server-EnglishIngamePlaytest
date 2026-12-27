monster("Morik the Gladiator", {
	description = "Morik the Gladiator",
	health = 1235, experience = 160, speed = 100,
	outfit = { look = 131, head = 38, body = 19, legs = 19, feet = 95, addons = 1 },
	corpse = 18173,
	reward_boss = true, pushes_creatures = false,

	retarget = false,
	flees_below = 10,

	says = {
		"To be the one you'll have to beat the one!",
		"Where did I put my ultimate health potion again?",
		"I am the best!",
		"I'll take your ears as a trophy!",
	},

	loot = {
		{ 8820 }, -- morik's helmet
	},

	resists = { energy = 10, earth = 10, fire = 10, ice = 10, holy = 10, death = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 110 }, chance = 15, radius = 3, effect = "hit area" },
		{ drunk = 5, every = 3, chance = 34, range = 7, missile = "whirling sword" },
	},

	armor = 20, defense = 22,

	summons = {
		most = 2,
		{ "Gladiator", chance = 10 },
	},
})
