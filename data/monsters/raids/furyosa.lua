monster("Furyosa", {
	description = "Furyosa",
	health = 25000, experience = 11500, speed = 135,
	outfit = { look = 149, head = 94, body = 79, legs = 77, feet = 3, addons = 3 },
	corpse = 18118,
	reward_boss = true,

	boss = { number = 987, rank = "nemesis" },

	steady = 70,
	avoids = { "fire", "energy", "poison" },

	says = { "MUHAHA!", "Back in black!", "Die!", "Dieeee!", "Caaarnaaage!", "Ahhhhrrrr!" },

	loot = {
		{ 3031, count = 200 }, -- gold coin
		{ 8016, count = 5 }, -- jalapeno pepper
		{ 3035, chance = 85, count = 25 }, -- platinum coin
		{ 19083, chance = 45 }, -- silver raid token
		{ 6558, chance = 35, count = 3 }, -- flask of demonic blood
		{ 6499, chance = 22.5 }, -- demonic essence
		{ 5944, chance = 21.5 }, -- soul orb
		{ "great spirit potion", chance = 21, count = 9 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15, count = 9 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13, count = 5 }, -- ASSUMED(15.40): the chance
		{ "assassin star", chance = 9.1, count = 16 }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 9 }, -- ASSUMED(15.40): the chance
		{ "small topaz", chance = 8, count = 8 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 8, count = 5 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.1, count = 7 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 6.9, count = 9 }, -- ASSUMED(15.40): the chance
		{ 5911, chance = 4 }, -- red piece of cloth
		{ "white piece of cloth", chance = 3.8 }, -- ASSUMED(15.40): the chance
		{ "yellow piece of cloth", chance = 3.2 }, -- ASSUMED(15.40): the chance
		{ "golden legs", chance = 3 }, -- ASSUMED(15.40): the chance
		{ "fire sword", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "noble axe", chance = 1.4 }, -- ASSUMED(15.40): the chance
		{ "wand of everblazing", chance = 1.2 }, -- ASSUMED(15.40): the chance
		{ "magma coat", chance = 1.2 }, -- ASSUMED(15.40): the chance
		{ "assassin dagger", chance = 0.98 }, -- ASSUMED(15.40): the chance
		{ "magma legs", chance = 0.91 }, -- ASSUMED(15.40): the chance
		{ 3007, chance = 0.41 }, -- crystal ring
		{ 3439, chance = 0.1 }, -- phoenix shield
		{ 19391, chance = 0.1 }, -- furious frock
		{ 6300, chance = 0.06 }, -- death ring
		{ 5944, chance = 0.05 }, -- soul orb
	},

	resists = { physical = 10, energy = 10, fire = 100, ice = 40, holy = 40, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 625 } },
		{ element = "death", damage = { 260, 310 }, chance = 20, radius = 6, effect = "death area" },
		{ element = "mana drain", damage = { 50, 210 }, chance = 10, length = 8, effect = "blocked hit" },
		{ element = "fire", damage = { 200, 300 }, chance = 10, length = 8, effect = "explosion" },
		{ element = "death", damage = { 300, 800 }, chance = 5, length = 8, effect = "death area" },
		{ element = "physical", damage = { 0, 150 }, every = 3, chance = 18, radius = 5, effect = "groundshaker", aim = "target" },
		{ "fury skill reducer", chance = 5 },
	},

	armor = 20, defense = 20,
	defenses = {
		{ invisible = 10, chance = 10, effect = "blue magic" },
		{ heals = { 500, 700 }, every = 7, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Fury", chance = 10 },
	},
})
