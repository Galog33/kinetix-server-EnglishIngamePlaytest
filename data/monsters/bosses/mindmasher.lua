-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Insectoid Worker.
monster("Mindmasher", {
	description = "Mindmasher",
	health = 9500, experience = 6000, speed = 120,
	outfit = { look = 403 },
	race = "venom",
	corpse = 12525,
	prey = false,

	boss = { number = 855, rank = "bane" },

	avoids = { "fire", "energy" },

	says = {
		"Chrrr! Chrr!",
		"Klk! Klk!",
	},

	loot = {
		{ 14225 }, -- dung ball
		{ "compound eye", count = 2 },
		{ "gold coin", count = 199 },
		{ "platinum coin", chance = 76.3, count = 4 },
		{ "great health potion", chance = 52.5, count = 2 },
		{ "great mana potion", chance = 47.5, count = 2 },
		{ "small sapphire", chance = 44.1, count = 2 },
		{ "small emerald", chance = 39, count = 2 },
		{ "ripper lance", chance = 33.9 },
		{ 3097, chance = 23.7 }, -- dwarven ring
		{ "yellow gem", chance = 15.3 },
		{ "twin hooks", chance = 10.2 },
		{ "spike sword", chance = 5.08 },
		{ "epee", chance = 3.39 },
		{ "grasshopper legs", chance = 1.69 },
		{ "carapace shield", chance = 1.69 },
		{ 281, chance = 1.69 }, -- giant shimmering pearl
	},

	resists = { physical = 5, energy = -5, earth = 100, fire = -10, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "mana drain", damage = { 50, 700 }, chance = 18, range = 7, effect = "energy loss", missile = "energy" },
		{ drunk = 6, chance = 12, range = 7, effect = "white sound" },
		{ over_time = { condition = "drowning", total = 200, every = 4 }, chance = 10, range = 7, effect = "bubbles" },
	},

	armor = 30, defense = 30, mitigation = 1.44,
	defenses = {
		{ heals = { 5, 20 }, chance = 30, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Mindmasher (Weak)", every = 2, chance = 20, most = 4 },
	},
})
