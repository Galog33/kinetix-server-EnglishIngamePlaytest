monster("Sight of Surrender", {
	health = 28000, experience = 17000, speed = 170,
	outfit = { look = 583 },
	race = "undead",
	corpse = 20144,
	prey = false,

	bestiary = {
		number = 1012, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Dark Grounds, Guzzlemaw Valley (if less than 100 Blowing Horns tasks have been done the day before) and the Silencer Plateau (when Silencer Resonating Chambers are used there).",
	},

	retarget = { every = 4, chance = 20 },
	steady = 80,

	shouts = {
		"BOW LOW!",
		"FEEL THE TRUE MEANING OF VANQUISH!",
		"HAHAHAHA DO YOU WANT TO AMUSE YOUR MASTER?",
		"NOW YOU WILL SURRENDER!",
	},

	loot = {
		{ "platinum coin", count = 15 },
		{ "sight of surrender's eye" },
		{ "broken visor" },
		{ "great mana potion", chance = 78, count = 5 },
		{ "ultimate health potion", chance = 76.7, count = 5 },
		{ "great spirit potion", chance = 72, count = 5 },
		{ "blue crystal splinter", chance = 40, count = 5 },
		{ "brown crystal splinter", chance = 30.41, count = 5 },
		{ "green crystal splinter", chance = 30, count = 5 },
		{ "violet crystal shard", chance = 24.8, count = 3 },
		{ "blue crystal shard", chance = 23, count = 3 },
		{ "green crystal shard", chance = 21.6, count = 3 },
		{ "stone skin amulet", chance = 14.3 },
		{ "crystal mace", chance = 5.5 },
		{ "might ring", chance = 5.1 },
		{ "cluster of solace", chance = 2.82, count = 2 },
		{ "steel boots", chance = 2.51 },
		{ "hammer of wrath", chance = 1.38 },
		{ "magic plate armor", chance = 1.38 },
		{ "tower shield", chance = 1.38 },
		{ "crown legs", chance = 0.92 },
		{ "crusader helmet", chance = 0.92 },
		{ "onyx flail", chance = 0.92 },
		{ "jade hammer", chance = 0.92 },
		{ 20208, chance = 0.46 }, -- string of mending
	},

	resists = { physical = 30, energy = 10, earth = 20, fire = 35, ice = 40, holy = -5, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1100 } },
		{ element = "energy", damage = { 500, 800 }, chance = 15, length = 8, effect = "yellow energy" },
		{ element = "physical", damage = { 0, 500 }, chance = 20, radius = 1, missile = "large rock", aim = "target" },
	},

	armor = 92, defense = 70, mitigation = 3.68,
	defenses = {
		{ heals = { 550, 1100 }, chance = 30, effect = "blue magic" },
		{ hastens = { by = 0.52, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
