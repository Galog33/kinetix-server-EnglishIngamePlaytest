-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Crawler.
monster("Shadowstalker", {
	description = "Shadowstalker",
	health = 6100, experience = 4000, speed = 125,
	outfit = { look = 456 },
	race = "venom",
	corpse = 13865,
	prey = false,

	boss = { number = 853, rank = "bane" },

	avoids = { "fire", "energy" },

	says = {
		"Chrssschrsss!",
		"Sssschrchrsss!",
	},

	loot = {
		{ "crawler head plating" },
		{ "gold coin", count = 192 },
		{ "platinum coin", chance = 88.2, count = 5 },
		{ "compound eye", chance = 76.5 },
		{ "great health potion", chance = 52.9 },
		{ "great mana potion", chance = 47.1, count = 2 },
		{ "small topaz", chance = 45.9, count = 2 },
		{ "small emerald", chance = 40, count = 2 },
		{ "yellow gem", chance = 14.1 },
		{ "war hammer", chance = 3.53 },
	},

	resists = { earth = 100, fire = -8, ice = -7, holy = -5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
	},

	armor = 38, defense = 38, mitigation = 2,
	defenses = {
		{ invisible = 5, chance = 10, effect = "blue magic" },
	},
})
