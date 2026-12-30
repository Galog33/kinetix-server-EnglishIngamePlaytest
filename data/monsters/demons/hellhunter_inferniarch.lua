monster("Hellhunter Inferniarch", {
	health = 11300, experience = 8100, speed = 175,
	outfit = { look = 1793 },
	race = "fire",
	corpse = 49994,

	bestiary = {
		number = 2600, class = "demon", kills = { 50, 500, 2500 }, points = 50, stars = 4,
		places = "Azzilon Castle Catacombs.",
	},

	steady = 80,

	shouts = { "Ardash... El...!", "Urrrglll!" },

	loot = {
		{ "platinum coin", chance = 100, count = 35 },
		{ "onyx arrow", chance = 10.2, count = 5 },
		{ "assassin star", chance = 8.32, count = 10 },
		{ "small amethyst", chance = 7.05, count = 4 },
		{ "cyan crystal fragment", chance = 3.84 },
		{ "demonic core essence", chance = 3.1 },
		{ "sniper arrow", chance = 3.03, count = 5 },
		{ "dark helmet", chance = 1.5 },
		{ "mummified demon finger", chance = 0.99 },
		{ 6299, chance = 0.9 }, -- death ring
		{ "demonic matter", chance = 0.79 },
		{ "hellhunter eye", chance = 0.472 },
		{ "composite hornbow", chance = 0.109 },
	},

	resists = { physical = 10, energy = 15, earth = -15, fire = -5, ["life drain"] = 100, ["mana drain"] = 100, ice = 5, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "death", damage = { 219, 261 }, chance = 15, range = 4, effect = "death area", missile = "bolt" },
	},

	armor = 73, defense = 15, mitigation = 3.5,
})
