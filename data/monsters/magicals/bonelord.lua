monster("Bonelord", {
	health = 260, experience = 170, speed = 75,
	outfit = { look = 17 },
	race = "venom",
	corpse = 5992,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 17, class = "magical", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ancient Temple, Alatar Lake, Mount Sternum Undead Cave, Desert Dungeon, Hellgate, Helheim, Fibula Dungeon, Villa Scapula, Hero Cave before Dragons, Eastern Drefia, Folda hidden cave, Maze of Lost Souls, way to Mintwallin, before Kazordoon city entrance, abandoned building east of Venore, Green Claw Swamp, north of the Venore Amazon Camp, Below Point of No Return in Outlaw Camp, Vandura Bonelord Cave, Triangle Tower, Hidden cave north of Port Hope, Deeper Banuta, Dark Cathedral, Shadow Tomb, Ancient Ruins Tomb, Tarpit Tomb, Mountain Tomb, Peninsula Tomb, Oasis Tomb and beneath Fenrock.",
	},

	distance = 4,
	avoids = { "fire", "energy" },

	says = {
		"You've got the look!",
		"Let me take a look at you.",
		"Eye for eye!",
		"I've got to look!",
		"Here's looking at you!",
	},

	loot = {
		{ "gold coin", chance = 99.4, count = 48 },
		{ 3059, chance = 4.99 }, -- spellbook
		{ "terra rod", chance = 0.51 },
		{ "two handed sword", chance = 3.95 },
		{ "morning star", chance = 7.02 },
		{ "longsword", chance = 9.06 },
		{ "steel shield", chance = 3.98 },
		{ "bonelord shield", chance = 0.11 },
		{ "bonelord eye", chance = 1 },
		{ "mana potion", chance = 0.3 },
		{ "small flask of eyedrops", chance = 5.06 },
	},

	resists = { earth = 100, fire = -10, ["life drain"] = 100, ice = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5 } },
		{ element = "energy", damage = { 15, 45 }, chance = 5, range = 7, missile = "energy" },
		{ element = "fire", damage = { 25, 45 }, chance = 5, range = 7, missile = "fire" },
		{ element = "death", damage = { 30, 50 }, chance = 5, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "earth", damage = { 5, 45 }, chance = 5, range = 7, missile = "poison" },
		{ element = "death", damage = { 5, 50 }, chance = 5, range = 7, missile = "death" },
		{ element = "life drain", damage = { 0, 45 }, chance = 5, range = 7, effect = "red magic" },
		{ element = "mana drain", damage = { 5, 35 }, chance = 5, range = 7 },
	},

	armor = 5, defense = 5, mitigation = 0.51,

	summons = {
		most = 6,
		{ "Skeleton", chance = 20 },
	},
})
