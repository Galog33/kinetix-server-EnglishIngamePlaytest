monster("Fahim the Wise", {
	description = "Fahim the Wise",
	health = 2000, experience = 1500, speed = 90,
	outfit = { look = 104 },
	corpse = 6033,
	reward_boss = true, pushes_creatures = false,

	prefers = { nearest = 100 },

	says = { "You should know better than to be an enemy of the Marid" },

	loot = {
		{ "blue piece of cloth", chance = 99.99, count = 4 },
		{ "jewelled belt", chance = 99.99 },
		{ "gold coin", chance = 95.24, count = 118 },
		{ "noble turban", chance = 66.67 },
		{ "royal spear", chance = 57.14, count = 3 },
		{ "shiny stone", chance = 47.62 },
		{ "strong mana potion", chance = 42.86, count = 3 },
		{ "blueberry", chance = 40.48, count = 22 },
		{ "mystic turban", chance = 33.33 },
		{ "small sapphire", chance = 14.29, count = 2 },
		{ "seeds", chance = 7.14 },
		{ "magma monocle", chance = 4.76 },
		{ "blue gem", chance = 2.38 },
		{ "small oil lamp", chance = 0.58 },
		{ 2948, chance = 0.48 }, -- wooden flute
		{ "heavy machete", chance = 0.38 },
	},

	resists = { fire = 1, ice = -15, holy = 1, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
		{ element = "energy", damage = { 100, 300 }, chance = 10, range = 7, missile = "energy ball" },
		{ element = "life drain", damage = { 30, 90 }, chance = 15, range = 7, effect = "red magic" },
		{ slows = { by = 0.65, lasts = 1.5 }, chance = 15, range = 7, effect = "red magic" },
		{ drunk = 6, chance = 10, range = 7, missile = "energy" },
		{ becomes = { monster = "rabbit", lasts = 4 }, chance = 1, range = 7, effect = "blue magic" },
		{ "djinn electrify", chance = 15, range = 5 },
		{ element = "energy", damage = { 30, 90 }, chance = 15, radius = 3, effect = "energy hit" },
	},

	armor = 20, defense = 20, mitigation = 2.06,
	defenses = {
		{ heals = { 50, 80 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "blue djinn", chance = 10 },
	},
})
