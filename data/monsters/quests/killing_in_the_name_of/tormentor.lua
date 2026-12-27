monster("Tormentor", {
	description = "Tormentor",
	health = 4100, experience = 3200, speed = 120,
	outfit = { look = 245 },
	corpse = 6339,
	reward_boss = true,

	flees_below = 300,
	avoids = { "fire", "energy" },

	says = {
		"Take a ride with me.",
		"Pffffrrrrrrrrrrrr.",
		"Close your eyes... I have something for you.",
		"I will make you scream.",
	},

	loot = {
		{ 6558 }, -- flask of demonic blood
		{ 6299 }, -- death ring
		{ 6499 }, -- demonic essence
		{ 10306 }, -- essence of a bad dream
		{ 3582, count = 2 }, -- ham
		{ 3035, chance = 90, count = 10 }, -- platinum coin
		{ 10312, chance = 81 }, -- scythe leg
		{ 3371, chance = 70 }, -- knight legs
		{ 5668, chance = 40 }, -- mysterious voodoo skull
		{ 6525, chance = 28 }, -- skeleton decoration
		{ 3342, chance = 14 }, -- war axe
		{ 7418, chance = 10 }, -- nightmare blade
		{ 3079, chance = 8 }, -- boots of haste
	},

	resists = { energy = 20, earth = 100, fire = 20, ["life drain"] = 100, ice = 10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 340 } },
		{ element = "death", damage = { 130, 170 }, chance = 10, range = 7, radius = 1, effect = "small clouds", missile = "death", aim = "target" },
		{ element = "earth", damage = { 250, 400 }, chance = 20, range = 7, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
	},

	armor = 25, defense = 25, mitigation = 1.23,
	defenses = {
		{ heals = { 60, 100 }, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.42, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
