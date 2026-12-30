-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Foam Stalker.
monster("Venerable Foam Stalker", {
	description = "a venerable foam stalker",
	health = 5650, experience = 3740, speed = 185,
	outfit = { look = 1562 },
	corpse = 39344,
	prey = false,

	distance = 2,

	says = {
		"Splaaaaash!",
		"Grrrgll!",
		"plopp ploploploop...",
		"dribble",
	},

	loot = {
		{ "foam stalker spume" },
		{ "platinum coin" },
		{ "halberd", chance = 10.2 },
		{ "combat knife", chance = 10.2 },
		{ "small emerald", chance = 8.84 },
		{ "flotsam", chance = 7.44 },
		{ "spike sword", chance = 6.98 },
		{ "soul orb", chance = 6.98 },
		{ "orichalcum pearl", chance = 6.98 },
		{ "white pearl", chance = 6.51 },
		{ 281, chance = 6.51 }, -- giant shimmering pearl
		{ "tusk shield", chance = 6.05 },
		{ "strong mana potion", chance = 6.05 },
		{ "remains of a fish", chance = 5.58 },
		{ "glacier shoes", chance = 5.58 },
		{ 3289, chance = 5.58 }, -- staff
		{ 3130, chance = 5.12 }, -- twigs
		{ "coral branch", chance = 3.72 },
		{ "black pearl", chance = 3.26 },
		{ "terra boots", chance = 3.26 },
		{ "mercenary sword", chance = 0.93 },
	},

	resists = { energy = -30, fire = 80, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 346 } },
		{ element = "ice", damage = { 236, 362 }, chance = 16, length = 5, spread = 3, effect = "water splash" },
		{ element = "ice", damage = { 150, 300 }, chance = 14, range = 7, radius = 2, effect = "ice area", missile = "ice", aim = "target" },
	},

	armor = 64, defense = 64, mitigation = 2.76,
	defenses = {
		{ heals = { 80, 113 }, chance = 20 },
	},
})
