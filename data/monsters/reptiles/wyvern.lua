monster("Wyvern", {
	health = 795, experience = 515, speed = 93,
	outfit = { look = 239 },
	corpse = 6301,
	illusionable = true,

	bestiary = {
		number = 290, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Beregar, Black Knight's Villa, Chor, Ghostlands, Chyllfroest, Crystal Gardens, Crystal Grounds, Dragon Lair (Edron), Drillworm Cave, Folda, Hero Fortress, Kazordoon, Green Djinn Tower, Mushroom Fields,Paradox Tower, Plains of Havoc, Plague Spike, Poachers' Camp (Ferngrims Gate), Stonehome, Tiquanda, Truffels Garden, Vandura Mountain, Vega, Venore, Wyvern Cave (Ferngrims Gate), Wyvern Hill and Wyvern Ulderek's Rock Cave.",
	},

	prefers = { nearest = 100 },
	flees_below = 300,
	avoids = { "fire", "energy" },

	says = { "Shriiiek" },

	loot = {
		{ "emerald bangle", chance = 0.54 },
		{ "small sapphire", chance = 5 },
		{ "gold coin", count = 90 },
		{ "wand of inferno", chance = 0.81 },
		{ "power bolt", chance = 3.4, count = 2 },
		{ "dragon ham", chance = 60.5, count = 3 },
		{ "wyvern fang", chance = 0.41 },
		{ "strong health potion", chance = 2.5 },
		{ "wyvern talisman", chance = 12.3 },
	},

	resists = { energy = 20, earth = 100, ice = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 }, over_time = { condition = "poison", total = 480, every = 4 } },
		-- poison
		{ over_time = { condition = "poison", total = 240, every = 2 }, chance = 15, length = 8, spread = 3, effect = "poison area" },
		{ drunk = 5, chance = 10, length = 3, spread = 2, effect = "red sound" },
	},

	armor = 19, defense = 25, mitigation = 1.21,
	defenses = {
		{ heals = { 45, 65 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "green magic" },
	},
})
