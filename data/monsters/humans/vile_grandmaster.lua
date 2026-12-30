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
		{ 3031, chance = 100, count = 174 }, -- gold coin
		{ 3035, chance = 75.41, count = 2 }, -- platinum coin
		{ 3577, chance = 9.56 }, -- meat
		{ 11510, chance = 7.93 }, -- scroll of heroic deeds
		{ 239, chance = 7.11 }, -- great health potion
		{ 3004, chance = 5.04 }, -- wedding ring
		{ 3030, chance = 3.6 }, -- small ruby
		{ 3029, chance = 3.58 }, -- small sapphire
		{ 11450, chance = 2.4 }, -- small notebook
		{ 5911, chance = 2.12 }, -- red piece of cloth
		{ 3279, chance = 2.07 }, -- war hammer
		{ 3381, chance = 1.14 }, -- crown armor
		{ 3280, chance = 0.83 }, -- fire sword
		{ 3382, chance = 0.772 }, -- crown legs
		{ 3385, chance = 0.646 }, -- crown helmet
		{ 3419, chance = 0.21 }, -- crown shield
		{ 3055, chance = 0.21 }, -- platinum amulet
		{ "piggy bank", chance = 0.154 },
	},

	resists = { physical = 20, energy = 25, earth = 25, fire = 25, ice = 10, holy = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 260 } },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 150, 225 }, every = 2 }, chance = 20, radius = 4, effect = "blood", missile = "throwing knife", aim = "target" },
	},

	armor = 40, defense = 50, mitigation = 2.35,
	defenses = {
		{ heals = { 220, 280 }, every = 4, chance = 15, effect = "blue magic" },
	},
})
