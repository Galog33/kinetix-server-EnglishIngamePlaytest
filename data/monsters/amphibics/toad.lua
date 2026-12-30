monster("Toad", {
	health = 135, experience = 60, speed = 105,
	outfit = { look = 222 },
	corpse = 6077,
	pushable = true, mana = 400, summonable = true, illusionable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 262, class = "amphibic", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "The Laguna Islands, Arena and Zoo Quarter, TiquandaTarantula Caves, Shadowthorn Bog God Temple, Northern Zao Plantations, Northern Brimstone Bug CavesBrimstone Bug Cave, Tainted Caves.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Ribbit! Ribbit!", "Ribbit!" },

	loot = {
		{ "gold coin", chance = 80, count = 20 },
		{ "war hammer", chance = 0.148 },
		{ "mace", chance = 2.854 },
		{ 3578, chance = 20 }, -- fish
		{ "poisonous slime", chance = 4.761 },
	},

	resists = { earth = 20, fire = -10, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 30 }, over_time = { condition = "poison", total = 20, every = 4 }, effect = "blood" },
		{ element = "earth", damage = { 8, 17 }, chance = 20, range = 7, effect = "green rings", missile = "poison" },
	},

	armor = 6, defense = 6, mitigation = 0.56,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
