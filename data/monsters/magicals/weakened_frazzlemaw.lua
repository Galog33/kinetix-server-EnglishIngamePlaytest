monster("Weakened Frazzlemaw", {
	health = 1200, experience = 1000, speed = 150,
	outfit = { look = 594 },
	corpse = 20233,

	bestiary = {
		number = 1442, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist.",
	},

	events = { "ThreatenedDreamsNightmareMonstersDeath" },

	says = {
		"Mwaaahgod! Overmwaaaaah! *gurgle*",
		"Mwaaaahnducate youuuuuu *gurgle*, mwaaah!",
		"Mmmwhamwhamwhah, mwaaah!",
	},
	shouts = { "MMMWAHMWAHMWAHMWAAAAH!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, chance = 60 }, -- platinum coin
		{ 3110, chance = 5 }, -- piece of iron
		{ 3114, chance = 12.68 }, -- skull
		{ 3115, chance = 10 }, -- bone
		{ 3116, chance = 5.5 }, -- big bone
		{ 3578, chance = 6.75, count = 3 }, -- fish
		{ 3582, chance = 6, count = 2 }, -- ham
		{ 5880, chance = 3 }, -- iron ore
		{ 5895, chance = 5 }, -- fish fin
		{ 7418, chance = 0.35 }, -- nightmare blade
		{ 238, chance = 10, count = 3 }, -- great mana potion
		{ 239, chance = 10, count = 2 }, -- great health potion
		{ 10389, chance = 0.3 }, -- sai
		{ 20062, chance = 1.2 }, -- cluster of solace
		{ 20198, chance = 12 }, -- frazzle tongue
		{ 20199, chance = 10.5 }, -- frazzle skin
		{ "fairy wings", chance = 15 },
	},

	resists = { physical = 5, energy = 15, earth = 20, fire = 10, ice = 5, holy = -5, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 80 },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 80, 200 }, every = 2 }, chance = 10, radius = 3, effect = "blood" },
		{ element = "physical", damage = { 0, 200 }, chance = 10, length = 5, effect = "explosion" },
		{ element = "physical", damage = { 0, 100 }, chance = 15, radius = 2, effect = "stones", missile = "large rock", aim = "target" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 15, radius = 5, effect = "red magic" },
		{ element = "mana drain", damage = { 50, 80 }, chance = 10, radius = 4, effect = "red magic" },
	},

	armor = 45, defense = 30, mitigation = 1.37,
	defenses = {
		{ heals = { 80, 225 }, chance = 15, effect = "poison hit" },
	},
})
