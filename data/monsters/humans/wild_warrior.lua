monster("Wild Warrior", {
	health = 135, experience = 60, speed = 95,
	outfit = { look = 131, head = 38, body = 38, legs = 38, feet = 38 },
	corpse = 18250,
	mana = 420, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 47, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Dark Cathedral, Outlaw Camp, North of Thais, Cyclopolis, in Edron Hero Cave and around it, the small camp near Femor Hills, in Ghostlands disguised as a statue.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Gimme your money!", "An enemy!" },

	loot = {
		{ 2991, chance = 0.52 }, -- doll
		{ "gold coin", chance = 49.07, count = 30 },
		{ "axe", chance = 30.71 },
		{ "mace", chance = 9.8 },
		{ "chain helmet", chance = 5.25 },
		{ "iron helmet", chance = 0.58 },
		{ "brass armor", chance = 2.54 },
		{ "steel shield", chance = 0.91 },
		{ "brass shield", chance = 17 },
		{ 3606, chance = 9.73, count = 2 }, -- egg
	},

	resists = { physical = -5, holy = 10, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 70 } },
	},

	armor = 8, defense = 20, mitigation = 0.46,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
