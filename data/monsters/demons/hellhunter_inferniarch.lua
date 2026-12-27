monster("Hellhunter Inferniarch", {
	health = 11300, experience = 8100, speed = 175,
	outfit = { look = 1793 },
	race = "fire",
	corpse = 49994,
	prey = false,

	bestiary = {
		number = 2600, class = "demon", kills = { 50, 500, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Azzilon Castle Catacombs.",
	},

	steady = 80,

	shouts = { "Ardash... El...!", "Urrrglll!" },

	loot = {
		{ "platinum coin", chance = 5, count = 35 },
		{ "assassin star", chance = 3, count = 10 },
		{ "demonic core essence", chance = 0.1 },
		{ "hellhunter eye", chance = 1.5 },
		{ "small amethyst", chance = 3, count = 4 },
		{ "dark helmet", chance = 1.5 },
		{ "sniper arrow", chance = 1.5, count = 5 },
		{ "demonic matter", chance = 4.761 },
		{ "onyx arrow", chance = 1, count = 5 },
		{ 6299, chance = 0.9 }, -- death ring
		{ "cyan crystal fragment", chance = 0.9 },
		{ "mummified demon finger", chance = 0.155 },
	},

	resists = { death = -15, earth = -15, ice = 5, physical = 10, energy = 15, ["life drain"] = 100, ["mana drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "death", damage = { 219, 261 }, chance = 15, range = 4, effect = "death area", missile = "bolt" },
	},

	armor = 73, defense = 15, mitigation = 2.19,
})
