monster("Blood Hand", {
	health = 700, experience = 750, speed = 96,
	outfit = { look = 552 },
	corpse = 18940,

	bestiary = {
		number = 974, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Drefia.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Blood for the dark god!", "Die, filth!", "For the Blood God!" },

	loot = {
		{ "gold coin", count = 130 },
		{ "necrotic rod", chance = 3 },
		{ "boots of haste", chance = 0.21 },
		{ "skull staff", chance = 0.13 },
		{ "mystic turban", chance = 0.79 },
		{ "white piece of cloth", chance = 0.84 },
		{ "red piece of cloth", chance = 0.5 },
		{ "noble axe", chance = 0.01 },
		{ "strong mana potion", chance = 5.59 },
		{ "spellbook of enlightenment", chance = 0.79 },
		{ "book of necromantic rituals", chance = 9.34 },
		{ 3039, chance = 0.71 }, -- red gem
		{ "lancet", chance = 10.68 },
		{ "horoscope", chance = 7.95 },
		{ "blood tincture in a vial", chance = 15.46 },
		{ "incantation notes", chance = 8.82 },
		{ "pieces of magic chalk", chance = 6.12 },
	},

	resists = { energy = 20, earth = 100, fire = -10, drown = 100, ice = 10, holy = -10, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 158 }, over_time = { condition = "poison", total = 80, every = 4 } },
		{ element = "life drain", damage = { 50, 100 }, chance = 20, radius = 4, effect = "red magic" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 10, radius = 4, effect = "blocked hit", aim = "target" },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 120, 160 }, every = 2 }, chance = 15, radius = 6, effect = "hit area" },
	},

	armor = 48, defense = 25, mitigation = 1.74,
	defenses = {
		{ heals = { 70, 90 }, chance = 20, effect = "blue magic" },
		{ chance = 10, radius = 1, effect = "insects" },
	},
})
