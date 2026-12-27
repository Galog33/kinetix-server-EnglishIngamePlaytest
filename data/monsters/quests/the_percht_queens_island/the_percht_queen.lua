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
		{ "piggy bank", chance = 80 },
		{ "royal star", chance = 80, count = 100 },
		{ "platinum coin", chance = 80, count = 5 },
		{ "energy bar", chance = 75 },
		{ "supreme health potion", chance = 65, count = 20 },
		{ "huge chunk of crude iron", chance = 64 },
		{ "mysterious remains", chance = 63 },
		{ "ultimate spirit potion", chance = 62, count = 20 },
		{ "ultimate mana potion", chance = 61, count = 20 },
		{ "bullseye potion", chance = 25.5, count = 10 },
		{ "chaos mace", chance = 25 },
		{ 30279, chance = 24.5 }, -- frozen claw
		{ "berserk potion", chance = 23, count = 10 },
		{ 3039, chance = 22.5 }, -- red gem
		{ "soul stone", chance = 224 },
		{ 30275, chance = 25 }, -- crown of the percht queen
		{ "flames of the percht queen", chance = 18 },
		{ "small ladybug", chance = 24.98 },
		{ "gold ingot", chance = 22.48 },
		{ "crystal coin", chance = 24.89, count = 2 },
		{ 281, chance = 21.58 }, -- giant shimmering pearl (green)
		{ "skull staff", chance = 19.85 },
		{ "magic sulphur", chance = 25.48 },
		{ "percht queen's frozen heart", chance = 26.8 },
		{ "percht skull", chance = 25.842 },
		{ 30277, chance = 25.84 }, -- icicle
		{ "silver token", chance = 5.48, count = 5 },
		{ "percht handkerchief", chance = 5.808 },
		{ "ring of the sky", chance = 5.1 },
		{ 23529, chance = 8.486 }, -- ring of blue plasma
		{ 30321, chance = 4.848 }, -- fly agaric
		{ "percht broom", chance = 6.485 },
		{ "ice hatchet", chance = 5.485 },
		{ 23533, chance = 4.858 }, -- ring of red plasma
		{ 23531, chance = 3.485 }, -- ring of green plasma
		{ "yellow gem", chance = 5.485 },
		{ "violet gem", chance = 6.485 },
		{ 23544, chance = 7.848 }, -- collar of red plasma
		{ 23543, chance = 5.485 }, -- collar of green plasma
		{ "green gem", chance = 5.485 },
		{ "blue gem", chance = 5.845 },
		{ "frozen chain", chance = 5.485 },
		{ 23542, chance = 5.158 }, -- collar of blue plasma
		{ "horseshoe", chance = 1.25 },
		{ "golden horseshoe", chance = 2.51 },
		{ "abyss hammer", chance = 1.48 },
		{ "golden bell", chance = 2.548 },
		{ "golden cotton reel", chance = 1.254 },
		{ "lucky pig", chance = 2.54 },
	},

	resists = { physical = 90, energy = 80, earth = 80, fire = 70, holy = 80, death = 90 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "ice", damage = { 100, 200 }, every = 1, chance = 15, range = 7, missile = "ice" },
	},

	armor = 79, defense = 40,
})
