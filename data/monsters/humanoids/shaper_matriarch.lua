monster("Shaper Matriarch", {
	health = 2000, experience = 1650, speed = 130,
	outfit = { look = 933 },
	corpse = 25071,
	pushes_creatures = false,

	bestiary = {
		number = 1394, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Old Masonry, Astral Shaper Ruins, small dungeon under the Formorgar Mines.",
	},

	retarget = false,
	distance = 4, flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Tar Marra Zik Tazz!" },

	loot = {
		{ 24390, chance = 6 }, -- ancient coin
		{ 3027, chance = 2.5 }, -- black pearl
		{ 24383, chance = 18, count = 2 }, -- cave turnip
		{ 24385, chance = 15 }, -- cracked alabaster vase
		{ 3728, chance = 6.8 }, -- dark mushroom
		{ 24392, chance = 4.3 }, -- gemmed figurine
		{ 3031, chance = 50.32, count = 150 }, -- gold coin
		{ 3035, chance = 80, count = 2 }, -- platinum coin
		{ 24962, chance = 2.8 }, -- prismatic quartz
		{ 24386, chance = 20 }, -- rhino horn carving
		{ 3098, chance = 1.3 }, -- ring of healing
		{ 8908, chance = 4.5 }, -- slightly rusted helmet
		{ 3114, chance = 10 }, -- skull
		{ 3030, chance = 4 }, -- small ruby
		{ 3081, chance = 1.5 }, -- stone skin amulet
		{ 237, chance = 15 }, -- strong mana potion
		{ 24387, chance = 15 }, -- tarnished rhino figurine
		{ 3072, chance = 2 }, -- wand of decay
		{ 8094, chance = 0.8 }, -- wand of voodoo
		{ 2901, chance = 2 }, -- waterskin
	},

	resists = { physical = -5, energy = -5, earth = 40, ice = 20, holy = 30, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 15, attack = 25 },
		{ element = "physical", damage = { 35, 160 }, chance = 35, range = 7, effect = "poison area", missile = "earth" },
		{ element = "physical", damage = { 35, 160 }, chance = 35, radius = 3, effect = "energy hit" },
		{ element = "physical", damage = { 0, 400 }, chance = 35, length = 6, spread = 3, effect = "death area" },
	},

	armor = 40, defense = 40, mitigation = 1.18,
	defenses = {
		{ heals = { 400, 500 }, chance = 15, effect = "blue magic" },
	},
})
