monster("Koshei the Deathless", {
	description = "Koshei the Deathless",
	health = 3000, experience = 0, speed = 195,
	outfit = { look = 99 },
	race = "undead",
	corpse = 7538,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	avoids = { "energy", "poison" },

	says = {
		"Your pain will be beyond imagination!",
		"You can't defeat me! I will resurrect and take your soul!",
		"Death is my ally!",
		"Welcome to my domain visitor!",
		"You will be my toy on the other side!",
		"What a disgusting smell of life!",
		"You will endure agony beyond thy death!",
		"Ahhh, your life energy tastes so delicious!",
	},

	resists = { physical = 20, energy = 90, earth = 100, fire = -10, ["life drain"] = 100, ice = 20, holy = -15, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 170 }, over_time = { condition = "poison", total = 300, every = 4 } },
		{ element = "life drain", damage = { 60, 250 }, every = 3, chance = 9, range = 1, effect = "blue magic" },
		{ element = "life drain", damage = { 70, 135 }, every = 1, chance = 11, radius = 3, effect = "red magic" },
		{ element = "death", damage = { 50, 140 }, chance = 9, length = 8, effect = "death area" },
		-- curse
		{ over_time = { condition = "curse", total = 54, every = 3 }, every = 3, chance = 15, range = 1 },
		{ slows = { by = 0.9, lasts = 30 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 20, defense = 20,
	defenses = {
		{ heals = { 150, 300 }, every = 1, chance = 30, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "bonebeast", every = 1, chance = 21 },
	},
})
