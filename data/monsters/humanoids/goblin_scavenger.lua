monster("Goblin Scavenger", {
	health = 60, experience = 37, speed = 66,
	outfit = { look = 297 },
	corpse = 6002,
	mana = 310, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 464, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Femor Hills, Edron Goblin Cave, and Fenrock.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Shiny, shiny!", "You mean!", "All mine!", "Uhh!", "Gimme gimme!" },

	loot = {
		{ "small stone", chance = 25.56, count = 2 },
		{ "gold coin", chance = 50.81, count = 9 },
		{ 3115, chance = 12.45 }, -- bone
		{ "mouldy cheese", chance = 7 },
		{ "dagger", chance = 18.28 },
		{ "short sword", chance = 8.9 },
		{ "bone club", chance = 5 },
		{ "leather helmet", chance = 10.18 },
		{ "leather armor", chance = 7.7 },
		{ "small axe", chance = 9.79 },
		{ 3578, chance = 13.64 }, -- fish
	},

	resists = { energy = 20, earth = -10, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ element = "physical", damage = { 0, 30 }, chance = 10, range = 7, missile = "spear" },
		{ element = "life drain", damage = { 22, 30 }, chance = 5, range = 7, effect = "red magic" },
		{ element = "death", damage = { 1, 30 }, chance = 5, range = 7, effect = "small clouds", missile = "sudden death" },
	},

	armor = 7, defense = 15, mitigation = 0.23,
	defenses = {
		{ heals = { 10, 16 }, chance = 15, effect = "energy hit" },
	},
})
