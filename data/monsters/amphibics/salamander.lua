monster("Salamander", {
	health = 70, experience = 25, speed = 60,
	outfit = { look = 529 },
	corpse = 17427,
	pushable = true, pushes_items = false,

	bestiary = {
		number = 913, class = "amphibic", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Shadowthorn in the bog god's temple, Drefia, around Lake Equivocolao when it's dirty.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Chrrch!" },

	loot = {
		{ "gold coin", chance = 71.9, count = 15 },
		{ "insectoid eggs", chance = 34.5, count = 5 },
		{ "arrow", chance = 7.89, count = 3 },
		{ 3003, chance = 5.19 }, -- rope
		{ "mace", chance = 3.78 },
		{ "brass helmet", chance = 2.18 },
		{ "health potion", chance = 1.48 },
		{ "bow", chance = 0.74 },
		{ 3307, chance = 0.49 }, -- scimitar
	},

	resists = { earth = 10 },

	attacks = {
		{ "melee", damage = { 0, 60 }, over_time = { condition = "poison", total = 10, every = 4 }, effect = "blood" },
	},

	armor = 3, defense = 5, mitigation = 0.2,
	defenses = {
		{ heals = { 0, 4 }, every = 6, chance = 20, effect = "blue magic" },
	},
})
