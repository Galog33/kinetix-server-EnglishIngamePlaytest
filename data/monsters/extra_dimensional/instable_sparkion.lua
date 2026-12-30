monster("Instable Sparkion", {
	health = 1900, experience = 1350, speed = 140,
	outfit = { look = 877 },
	race = "venom",
	corpse = 23388,

	bestiary = {
		number = 1264, class = "extra dimensional", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Otherworld Dwarf Bridge",
	},

	retarget = { every = 2, chance = 10 },
	avoids = { "energy" },

	says = { "Zzing!", "Frizzle!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, chance = 89 }, -- platinum coin
		{ 16124, chance = 8.37 }, -- blue crystal splinter
		{ 23503, chance = 7.32 }, -- sparkion tail
		{ 23504, chance = 6.96 }, -- sparkion legs
		{ 23505, chance = 6.9 }, -- sparkion stings
		{ 23502, chance = 6 }, -- sparkion claw
		{ "cyan crystal fragment", chance = 5.67 },
		{ "small sapphire", chance = 5.24, count = 2 },
		{ 23545, chance = 4.9 }, -- energy drink
		{ 7642, chance = 4.8 }, -- great spirit potion
		{ 238, chance = 4.4 }, -- great mana potion
		{ 16119, chance = 4.31 }, -- blue crystal shard
		{ 239, chance = 4.2 }, -- great health potion
		{ 23535, chance = 4.2 }, -- energy bar
		{ "wand of cosmic energy", chance = 0.494 },
	},

	resists = { physical = 5, energy = 80, earth = -15, fire = 20, ice = 60, holy = 5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "physical", damage = { 250, 350 }, chance = 20, length = 6, effect = "groundshaker" },
		{ element = "energy", damage = { 150, 200 }, chance = 25, range = 5, effect = "energy hit", missile = "energy ball" },
		-- energy damage
		{ over_time = { condition = "energy", total = { 300, 600 }, every = 2 }, chance = 20, range = 6, radius = 4, effect = "purple energy", missile = "energy", aim = "target" },
	},

	armor = 37, defense = 35, mitigation = 1.87,
	defenses = {
		{ hastens = { by = 0.36, lasts = 6 }, chance = 10, effect = "red magic" },
		{ heals = { 50, 80 }, chance = 5, effect = "blue magic" },
	},
})
