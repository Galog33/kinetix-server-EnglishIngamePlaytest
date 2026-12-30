monster("Foam Stalker", {
	health = 4500, experience = 3525, speed = 185,
	outfit = { look = 1562 },
	corpse = 39344,
	pushes_creatures = false,

	bestiary = {
		number = 2259, class = "elemental", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Great Pearl Fan Reef",
	},

	retarget = false,
	prefers = {},
	distance = 2,
	avoids = { "fire", "poison" },

	says = { "splash", "gurgle", "dribble" },

	loot = {
		{ "platinum coin", count = 50 },
		{ "halberd", chance = 11.025 },
		{ "strong mana potion", chance = 9.728 },
		{ "orichalcum pearl", chance = 9.728 },
		{ "spike sword", chance = 8.301 },
		{ "combat knife", chance = 7.004 },
		{ "flotsam", chance = 6.874 },
		{ "white pearl", chance = 6.485 },
		{ 3130, chance = 6.355 }, -- twigs
		{ 3289, chance = 6.355 }, -- staff
		{ "remains of a fish", chance = 5.966 },
		{ "glacier shoes", chance = 5.707 },
		{ "coral branch", chance = 4.929 },
		{ "soul orb", chance = 4.929 },
		{ 3027, chance = 4.669 }, -- black pearl
		{ "small diamond", chance = 3.891 },
		{ "small emerald", chance = 3.243, count = 2 },
		{ "terra boots", chance = 2.64 },
		{ 281, chance = 2.205 }, -- giant shimmering pearl (green)
		{ "knight legs", chance = 1.09 },
		{ "mercenary sword", chance = 0.945 },
		{ "violet gem", chance = 0.557 },
		{ 50152, chance = 0.266 }, -- collar of orange plasma
		{ "might ring", chance = 0.0727 },
	},

	resists = { energy = -30, fire = 80, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 300 } },
		{ "foamsplash", damage = { 100, 300 }, every = 5, chance = 50 },
		{ element = "ice", damage = { 100, 300 }, every = 2.5, chance = 35, length = 6, effect = "energy loss" },
		{ element = "ice", damage = { 100, 300 }, chance = 45, range = 4, radius = 1, effect = "ice attack", missile = "ice", aim = "target" },
		{ element = "ice", damage = { 100, 300 }, every = 1, chance = 15, radius = 4, effect = "ice area" },
	},

	armor = 64, defense = 64, mitigation = 2.76,
	defenses = {
		{ heals = { 80, 113 }, chance = 20 },
	},
})
