monster("The Percht Queen", {
	description = "The Percht Queen",
	health = 2300, experience = 500, speed = 0,
	outfit = { item = 30340 }, -- (frozen) // lookTypeEx = 30341 (thawed)
	race = "undead",
	corpse = 30272,
	reward_boss = true, pushes_items = false,

	boss = { number = 1744, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "soul stone", chance = 224 },
		{ "piggy bank", chance = 80 },
		{ "royal star", chance = 80, count = 100 },
		{ "platinum coin", chance = 80, count = 5 },
		{ "energy bar", chance = 75 },
		{ "supreme health potion", chance = 65, count = 20 },
		{ "huge chunk of crude iron", chance = 64 },
		{ "mysterious remains", chance = 63 },
		{ "ultimate spirit potion", chance = 62, count = 20 },
		{ "ultimate mana potion", chance = 61, count = 20 },
		{ "percht skull", chance = 25.842 },
		{ "bullseye potion", chance = 25.5, count = 10 },
		{ "magic sulphur", chance = 25.48 },
		{ "chaos mace", chance = 25 },
		{ 30275, chance = 25 }, -- crown of the percht queen
		{ "crystal coin", chance = 24.89, count = 2 },
		{ "berserk potion", chance = 23, count = 10 },
		{ 3039, chance = 22.5 }, -- red gem
		{ "gold ingot", chance = 22.48 },
		{ "mastermind potion", chance = 21.7, count = { 10, 10 } },
		{ 281, chance = 21.58 }, -- giant shimmering pearl (green)
		{ "skull staff", chance = 19.85 },
		{ "flames of the percht queen", chance = 18 },
		{ 23529, chance = 8.486 }, -- ring of blue plasma
		{ 23544, chance = 7.848 }, -- collar of red plasma
		{ 30277, chance = 7.55 }, -- icicle
		{ "percht broom", chance = 6.485 },
		{ "violet gem", chance = 6.485 },
		{ "blue gem", chance = 5.845 },
		{ "percht handkerchief", chance = 5.808 },
		{ "ice hatchet", chance = 5.485 },
		{ "yellow gem", chance = 5.485 },
		{ 23543, chance = 5.485 }, -- collar of green plasma
		{ "green gem", chance = 5.485 },
		{ "frozen chain", chance = 5.485 },
		{ "silver token", chance = 5.48, count = 5 },
		{ 23542, chance = 5.158 }, -- collar of blue plasma
		{ "ring of the sky", chance = 5.1 },
		{ 23533, chance = 4.858 }, -- ring of red plasma
		{ 30321, chance = 4.848 }, -- fly agaric
		{ 23531, chance = 3.485 }, -- ring of green plasma
		{ "percht queen's frozen heart", chance = 3.4 },
		{ 30279, chance = 3.02 }, -- frozen claw
		{ "golden bell", chance = 2.548 },
		{ "lucky pig", chance = 2.54 },
		{ "golden horseshoe", chance = 2.51 },
		{ 3341, chance = 2.21 }, -- arcane staff
		{ "small ladybug", chance = 1.89 },
		{ "abyss hammer", chance = 1.48 },
		{ "golden cotton reel", chance = 1.254 },
		{ "horseshoe", chance = 1.25 },
		{ 282, chance = 0.19 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
	},

	resists = { physical = 90, energy = 80, earth = 80, fire = 70, holy = 80, death = 90 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "ice", damage = { 100, 200 }, every = 1, chance = 15, range = 7, missile = "ice" },
	},

	armor = 79, defense = 40,
})
