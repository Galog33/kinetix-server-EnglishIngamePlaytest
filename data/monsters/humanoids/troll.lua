monster("Troll", {
	health = 50, experience = 20, speed = 63,
	outfit = { look = 15 },
	corpse = 5960,
	mana = 290, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 15, class = "humanoid", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "In many dungeons around Tibia like the troll cave in Thais, south of Carlin (out the east exit and down the hole), Island of Destiny, Edron Troll Cave, and in Ab'Dendriel. Also found in Rookgaard.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Hmmm, bugs", "Hmmm, dogs", "Grrr", "Groar", "Gruntz!" },

	loot = {
		{ "gold coin", chance = 65.3, count = 12 },
		{ "hand axe", chance = 18 },
		{ "meat", chance = 15 },
		{ "spear", chance = 13 },
		{ "leather helmet", chance = 12 },
		{ "leather boots", chance = 10 },
		{ 3003, chance = 7.95 }, -- rope
		{ "studded club", chance = 5 },
		{ 3412, chance = 4.73 }, -- wooden shield
		{ 23986, chance = 2.19 }, -- heavy old tome
		{ "bunch of troll hair", chance = 1 },
		{ "silver amulet", chance = 0.08 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 15 } },
	},

	armor = 6, defense = 10, mitigation = 0.32,
})
