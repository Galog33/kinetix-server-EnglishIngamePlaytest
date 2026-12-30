monster("Pirat Scoundrel", {
	health = 2200, experience = 1600, speed = 190,
	outfit = { look = 1346, head = 97, body = 119, legs = 80, feet = 80 },
	corpse = 35380,
	pushes_creatures = false,

	bestiary = {
		number = 2037, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Pirat Mine, The Wreckoning",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "poison" },

	says = { "Aye, aye!", "Walk the plank!", "Blimey!" },

	loot = {
		{ "great mana potion", chance = 10.7 },
		{ 35588, chance = 7.7 }, -- grappling hook
		{ "wand of inferno", chance = 7.5 },
		{ "pirate coin", chance = 6.75, count = 10 },
		{ "pirat's tail", chance = 5.28 },
		{ "wand of starstorm", chance = 4.75 },
		{ "springsprout rod", chance = 3.88 },
		{ "wand of voodoo", chance = 3.01 },
	},

	resists = { physical = 20, energy = 26, earth = -30 },
	immune = { "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "energy", damage = { 110, 180 }, chance = 20, range = 7, radius = 7, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 100, 140 }, chance = 15, radius = 3, effect = "energy hit", aim = "target" },
		{ element = "energy", damage = { 90, 120 }, chance = 10, radius = 3, effect = "energy hit" },
	},

	armor = 60, defense = 45, mitigation = 2.76,
})
