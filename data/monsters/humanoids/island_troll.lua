monster("Island Troll", {
	health = 50, experience = 20, speed = 63,
	outfit = { look = 282 },
	corpse = 865,
	mana = 290, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 277, class = "humanoid", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Goroma.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Hmmm, turtles", "Hmmm, dogs", "Hmmm, worms", "Groar", "Gruntz!" },

	loot = {
		{ 3003, chance = 8 }, -- rope
		{ "gold coin", chance = 60, count = 10 },
		{ "silver amulet", chance = 0.07 },
		{ "hand axe", chance = 18 },
		{ "spear", chance = 20 },
		{ "studded club", chance = 5 },
		{ "leather helmet", chance = 10 },
		{ 3412, chance = 16 }, -- wooden shield
		{ "leather boots", chance = 10.5 },
		{ "mango", chance = 5 },
		{ 5901, chance = 30 }, -- wood
		{ "marlin", chance = 0.04 },
	},

	attacks = {
		{ "melee", damage = { 0, 10 } },
	},

	armor = 6, defense = 10, mitigation = 0.32,
})
