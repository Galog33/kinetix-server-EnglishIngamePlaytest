monster("Dworc Voodoomaster", {
	health = 80, experience = 55, speed = 75,
	outfit = { look = 214 },
	corpse = 6055,
	pushes_items = false, illusionable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 214, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "South of Port Hope around Trapwood. There is also a group of 3 voodoomasters and 2 crypt shamblers on the shore east of Trapwood.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 15, steady = 80,
	avoids = { "fire", "energy" },

	says = { "Grow truk grrrrr.", "Brak brrretz!", "Prek tars, dekklep zurk." },

	loot = {
		{ 2920, chance = 6 }, -- torch
		{ "gold coin", chance = 75, count = 17 },
		{ "strange symbol", chance = 0.5 },
		{ 3114, chance = 1.95, count = 3 }, -- skull
		{ 3115, chance = 5.8 }, -- bone
		{ 3116, chance = 3 }, -- big bone
		{ "poison dagger", chance = 1 },
		{ "leather armor", chance = 10 },
		{ 3002, chance = 0.13 }, -- voodoo doll
		{ "tribal mask", chance = 0.5 },
		{ "health potion", chance = 0.6 },
	},

	resists = { earth = 100, fire = -15, ice = -10, holy = 35, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "life drain", damage = { 0, 40 }, chance = 10, range = 1, effect = "red magic" },
		{ slows = { by = 0.8, lasts = 5 }, chance = 10, range = 7, effect = "red magic" },
		{ drunk = 10, chance = 10, range = 7, effect = "teleport", missile = "energy" },
		{ becomes = { monster = "chicken", lasts = 5 }, chance = 10, range = 7, effect = "blue magic" },
		{ element = "earth", damage = { 6, 18 }, chance = 10, radius = 6, effect = "green rings" },
		{ leaves = "poison field", chance = 10, range = 7, radius = 1, missile = "poison", aim = "target" },
	},

	armor = 3, defense = 10, mitigation = 0.32,
	defenses = {
		{ heals = { 3, 9 }, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.2, lasts = 4 }, chance = 15, effect = "red magic" },
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
