monster("Weakened Frazzlemaw", {
	health = 1200, experience = 1000, speed = 150,
	outfit = { look = 594 },
	corpse = 20233,

	bestiary = {
		number = 1442, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist.",
	},

	says = {
		"Mwaaahgod! Overmwaaaaah! *gurgle*",
		"Mwaaaahnducate youuuuuu *gurgle*, mwaaah!",
		"Mmmwhamwhamwhah, mwaaah!",
	},
	shouts = { "MMMWAHMWAHMWAHMWAAAAH!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, chance = 60, count = 2 }, -- platinum coin
		{ "fairy wings", chance = 15, count = 2 },
		{ 3114, chance = 12.68 }, -- skull
		{ 20198, chance = 12 }, -- frazzle tongue
		{ 20199, chance = 10.5 }, -- frazzle skin
		{ 3115, chance = 10 }, -- bone
		{ 238, chance = 10, count = 5 }, -- great mana potion
		{ 239, chance = 10, count = 2 }, -- great health potion
		{ "remains of a fish", chance = 9.71, count = 2 },
		{ 3578, chance = 6.75, count = 3 }, -- fish
		{ 3582, chance = 6, count = 2 }, -- ham
		{ 3116, chance = 5.5 }, -- big bone
		{ 3110, chance = 5, count = 2 }, -- piece of iron
		{ 5895, chance = 5 }, -- fish fin
		{ 5880, chance = 3 }, -- iron ore
		{ 7418, chance = 0.35 }, -- nightmare blade
		{ 10389, chance = 0.3 }, -- sai
		{ 20062, chance = 0.15 }, -- cluster of solace
		{ 50183, chance = 0.055 }, -- sais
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

	armor = 45, defense = 30, mitigation = 2.18,
	defenses = {
		{ heals = { 80, 225 }, chance = 15, effect = "poison hit" },
	},
})
