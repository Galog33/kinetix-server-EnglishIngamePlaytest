monster("Blood Priest", {
	health = 820, experience = 900, speed = 99,
	outfit = { look = 553 },
	corpse = 18945,

	bestiary = {
		number = 961, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Drefia and Old Fortress.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "The Blood God is thirsty!", "Give your blood to the Dark God!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 71 },
		{ "incantation notes", chance = 14.66 },
		{ "blood tincture in a vial", chance = 14.46 },
		{ "lancet", chance = 14.41 },
		{ "book of necromantic rituals", chance = 13.55 },
		{ "horoscope", chance = 9.27 },
		{ "pieces of magic chalk", chance = 7.77 },
		{ "strong mana potion", chance = 6 },
		{ "small ruby", chance = 3.51, count = 2 },
		{ "white piece of cloth", chance = 3.04 },
		{ "mystic turban", chance = 2.17 },
		{ 3039, chance = 0.88 }, -- red gem
		{ "red piece of cloth", chance = 0.64 },
		{ "underworld rod", chance = 0.47 },
		{ "spellbook of warding", chance = 0.29 },
		{ "skull staff", chance = 0.18 },
		{ "spellbook of mind control", chance = 0.18 },
		{ "boots of haste", chance = 0.12 },
		{ "noble axe", chance = 0.0739 },
	},

	resists = { physical = -8, energy = 15, earth = 100, fire = -8, drown = 100, ice = 15, holy = -8, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 }, over_time = { condition = "poison", total = 100, every = 4 } },
		{ element = "death", damage = { 60, 100 }, chance = 20, range = 7, effect = "small clouds", missile = "death" },
		{ element = "life drain", damage = { 40, 60 }, chance = 15, radius = 4, effect = "red magic" },
		{ element = "mana drain", damage = { 80, 130 }, every = 3, chance = 10, range = 1, length = 7, effect = "hit area" },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 160, 290 }, every = 2 }, chance = 5, range = 1, radius = 1, aim = "target" },
	},

	armor = 55, defense = 30, mitigation = 1.87,
	defenses = {
		{ heals = { 80, 120 }, chance = 20, effect = "blue magic" },
	},
})
