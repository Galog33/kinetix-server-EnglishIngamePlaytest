monster("Juvenile Cyclops", {
	health = 260, experience = 130, speed = 80,
	outfit = { look = 22 },
	corpse = 5962,
	mana = 490, summonable = true, illusionable = true,

	retarget = { every = 2, chance = 5 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, count = 25 }, -- gold coin
		{ 3577, chance = 30.07 }, -- meat
		{ 3264, chance = 21.62 }, -- sword
		{ 3276, chance = 20.2 }, -- hatchet
		{ 3286, chance = 18.92 }, -- mace
		{ 3352, chance = 12.16 }, -- chain helmet
		{ 3358, chance = 10.81 }, -- chain armor
		{ 3362, chance = 9.46 }, -- studded legs
		{ 9657, chance = 4.05 }, -- cyclops toe
		{ 3410, chance = 1.35 }, -- plate shield
		{ 3012, chance = 1.35 }, -- wolf tooth chain
		{ "health potion", chance = 0.998 },
	},

	resists = { energy = 10, fire = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 20, attack = 30 },
		{ element = "physical", damage = { 0, 20 }, chance = 10, range = 7, missile = "large rock" },
	},

	armor = 11, defense = 22, mitigation = 0.99,
})
