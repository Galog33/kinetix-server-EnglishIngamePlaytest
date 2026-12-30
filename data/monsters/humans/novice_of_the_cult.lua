monster("Novice of the Cult", {
	health = 285, experience = 100, speed = 100,
	outfit = { look = 133, head = 114, body = 114, legs = 76, feet = 114 },
	corpse = 18186,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 255, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Liberty Bay Cult Cave, Formorgar Mines, Yalahar Magician Quarter, in the caves on top of the Hrodmir mountains.",
	},

	flees_below = 40,
	avoids = { "fire", "energy", "poison" },

	says = { "Fear us!", "You will not tell anyone what you have seen!", "Your curiosity will be punished!" },

	loot = {
		{ 2828, chance = 0.7 }, -- book
		{ "small diamond", chance = 0.21 },
		{ "gold coin", chance = 43.38, count = 40 },
		{ "wand of vortex", chance = 0.45 },
		{ "garlic necklace", chance = 0.42 },
		{ 3097, chance = 0.5 }, -- dwarven ring
		{ "scarf", chance = 2.9 },
		{ "pirate voodoo doll", chance = 0.52 },
		{ 6087, chance = 0.97 }, -- music sheet
		{ "cultish robe", chance = 1.03 },
		{ "rope belt", chance = 5.91 },
	},

	resists = { physical = -10, energy = -8, earth = 10, fire = -5, ice = 10, holy = 10, death = -8 },

	attacks = {
		{ "melee", damage = { 0, 65 }, over_time = { condition = "poison", total = 1, every = 4 } },
		{ element = "life drain", damage = { 20, 80 }, chance = 15, range = 7, radius = 1, effect = "red magic", missile = "poison", aim = "target" },
	},

	armor = 15, defense = 15, mitigation = 0.97,
	defenses = {
		{ heals = { 20, 40 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "Chicken", chance = 10 },
	},
})
