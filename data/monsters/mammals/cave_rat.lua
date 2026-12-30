monster("Cave Rat", {
	health = 30, experience = 10, speed = 75,
	outfit = { look = 56 },
	corpse = 5964,
	mana = 250, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 56, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Almost everywhere in tibia, they seem to have a nest-like place in Greenshore, a semi-large spawn at the entrance to the Port Hope troll cave and in cave near Ankrahmun ship. Also appears in Rat Plague in Thais and Rat Plague in Rookgaard.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 3,
	avoids = { "fire", "energy", "poison" },

	says = { "Meep!", "Meeeeep!" },

	loot = {
		{ "gold coin", chance = 85, count = 2 },
		{ 3607, chance = 30 }, -- cheese
		{ "worm", chance = 9.7, count = 2 },
		{ "cookie", chance = 0.945 },
	},

	resists = { fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 10 } },
	},

	armor = 1, defense = 5, mitigation = 0.16,
})
