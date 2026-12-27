monster("Cobra Scout", {
	health = 8500, experience = 7310, speed = 150,
	outfit = { look = 1217, head = 1, body = 1, legs = 102, feet = 78, addons = 2 },
	corpse = 31635,

	bestiary = {
		number = 1776, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Cobra Bastion.",
	},

	prefers = { nearest = 100 },
	distance = 4,

	says = { "Think I can't see you? Think again...", "You don't stand a chance!", "What are you looking for?" },

	loot = {
		{ "platinum coin", chance = 74, count = 9 },
		{ "earth arrow", chance = 19.49, count = 28 },
		{ "stone skin amulet", chance = 6.8 },
		{ "gold ingot", chance = 5.75 },
		{ "cheesy figurine", chance = 13.8 },
		{ "opal", chance = 23.8, count = 5 },
		{ "cobra crest", chance = 15.45 },
		{ "small emerald", chance = 3, count = 2 },
		{ "violet gem", chance = 1.3 },
		{ "yellow gem", chance = 3.06 },
		{ "green gem", chance = 1.21 },
		{ 3039, chance = 4.8 }, -- red gem
		{ "sacred tree amulet", chance = 5.1 },
		{ "green crystal shard", chance = 2.13 },
		{ 23533, chance = 0.74 }, -- ring of red plasma
	},

	resists = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "earth", damage = { 350, 450 }, chance = 22, missile = "sniper arrow" },
		{ element = "earth", damage = { 300, 420 }, chance = 16, radius = 4, effect = "green rings", missile = "poison arrow", aim = "target" },
		{ element = "physical", damage = { 300, 380 }, chance = 12, radius = 3, effect = "groundshaker" },
	},

	armor = 81, defense = 81, mitigation = 2.16,

	on_spawn = function(monster)
		monster:handleCobraOnSpawn()
	end,
})
