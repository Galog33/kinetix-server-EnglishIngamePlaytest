monster("Spectre", {
	health = 1350, experience = 2100, speed = 140,
	outfit = { look = 235 },
	race = "undead",
	corpse = 6347,

	bestiary = {
		number = 286, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Pits of Inferno, The Crystal Caves and The Soul Well in The Inquisition Quest, Drefia Grim Reaper Dungeons, as well in Vengoth.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Revenge ... is so ... sweet.", "Life...force! Feed me your... lifeforce", "Mor... tals!", "Buuuuuh" },

	loot = {
		{ 2949, chance = 9.62 }, -- lyre
		{ "silver brooch", chance = 0.85 },
		{ "silver brooch", chance = 0.11 },
		{ 3019, chance = 0.11 }, -- demonbone amulet
		{ "gold coin", chance = 33, count = 100 },
		{ "gold coin", chance = 33, count = 100 },
		{ "gold coin", chance = 33, count = 97 },
		{ "platinum coin", chance = 3.85, count = 7 },
		{ 3049, chance = 0.19 }, -- stealth ring
		{ "wand of cosmic energy", chance = 9.8 },
		{ "blank rune", chance = 30.31, count = 2 },
		{ "white piece of cloth", chance = 3.8 },
		{ "soul orb", chance = 6.005 },
		{ 6299, chance = 0.28 }, -- death ring
		{ "demonic essence", chance = 6.27 },
		{ "relic sword", chance = 0.7 },
		{ "great mana potion", chance = 0.92 },
		{ "shiny stone", chance = 1 },
	},

	resists = { physical = 90, energy = -8, earth = 100, fire = -8, ["life drain"] = 100, drown = 100, ice = 1, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 308 }, over_time = { condition = "poison", total = 300, every = 4 } },
		{ drunk = 6, chance = 15, radius = 4, effect = "purple sound" },
		{ "spectre drown", chance = 15 },
		{ element = "mana drain", damage = { 100, 400 }, chance = 15, range = 7 },
		{ element = "life drain", damage = { 300, 550 }, chance = 20, range = 7, effect = "red magic" },
	},

	armor = 40, defense = 35, mitigation = 1.04,
	defenses = {
		{ heals = { 100, 700 }, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.29, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
