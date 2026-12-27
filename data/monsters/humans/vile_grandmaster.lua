monster("Vile Grandmaster", {
	health = 1700, experience = 1500, speed = 140,
	outfit = { look = 268, head = 59, body = 19, legs = 95, feet = 94, addons = 1 },
	corpse = 22023,
	pushes_creatures = false,

	bestiary = {
		number = 1147, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Old Fortress (north of Edron), Old Masonry, Forbidden Temple (Carlin).",
	},

	retarget = { every = 4, chance = 20 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"Is that the best, you can throw at me?",
		"I've seen orcs tougher than you!",
		"I will end this now!",
		"Your gods won't help you!",
		"You'll make a fine trophy!",
	},

	loot = {
		{ 7364, chance = 1.21, count = 4 }, -- sniper arrow
		{ 3031, chance = 75.41, count = 30 }, -- gold coin
		{ 3035, chance = 75.41, count = 2 }, -- platinum coin
		{ 3592, chance = 1.21 }, -- grapes
		{ 3577, chance = 1.21, count = 2 }, -- meat
		{ 239, chance = 1.21 }, -- great health potion
		{ 3269, chance = 1.61 }, -- halberd
		{ 3658, chance = 0.51 }, -- red rose
		{ 3003, chance = 1.51 }, -- rope
		{ 11510, chance = 0.91 }, -- scroll of heroic deeds
		{ 11450, chance = 0.91 }, -- small notebook
		{ 3030, chance = 0.81, count = 2 }, -- small ruby
		{ 3029, chance = 0.81, count = 2 }, -- small sapphire
		{ 3004, chance = 0.51 }, -- wedding ring
		{ 5911, chance = 0.21 }, -- red piece of cloth
		{ 3279, chance = 0.21 }, -- war hammer
		{ 3381, chance = 0.31 }, -- crown armor
		{ 3280, chance = 0.21 }, -- fire sword
		{ 3385, chance = 0.31 }, -- crown helmet
		{ 3419, chance = 0.21 }, -- crown shield
		{ 3382, chance = 0.11 }, -- crown legs
		{ 3055, chance = 0.21 }, -- platinum amulet
	},

	resists = { physical = 20, energy = 25, earth = 25, fire = 25, ice = 10, holy = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 260 } },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 150, 225 }, every = 2 }, chance = 20, radius = 4, effect = "blood", missile = "throwing knife", aim = "target" },
	},

	armor = 40, defense = 50, mitigation = 1.48,
	defenses = {
		{ heals = { 220, 280 }, every = 4, chance = 15, effect = "blue magic" },
	},
})
