-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Gloom Maw", {
	health = 8700, experience = 7550, speed = 215,
	outfit = { look = 1867 },
	race = "undead",
	corpse = 51584,

	bestiary = {
		number = 2669, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Norcferatu Dungeons, Norcferatu Fortress.",
	},

	says = { "Krrrrk!", "<slobber>", "<sniff><sniff>!" },

	loot = {
		{ 3035, chance = 74.09, count = 38 }, -- platinum coin
		{ "piece of frozen night", chance = 7.74 },
		{ "onyx chip", chance = 5.39, count = 2 },
		{ "black pearl", chance = 4.8 },
		{ "chain leash", chance = 4.8 },
		{ "bat wing", chance = 2.55, count = 2 },
		{ "black shield", chance = 2.5 },
		{ 3039, chance = 2.4 }, -- red gem
		{ 51487, chance = 1.13 }, -- norcferatu talisman
		{ "batwing hat", chance = 0.59 },
		{ "stone skin amulet", chance = 0.54 },
		{ 51470, chance = 0.34 }, -- tiny bat coffin
	},

	resists = { energy = -10, earth = -10, fire = -5, holy = -5, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 520 } },
		{ element = "life drain", damage = { 300, 560 }, chance = 18, radius = 3, effect = "blood" },
		{ element = "earth", damage = { 250, 500 }, chance = 14, length = 5, spread = 3, effect = "black blood" },
		{ frightens = 2, chance = 8, range = 5, effect = "ghost smoke" },
	},

	armor = 68, defense = 68, mitigation = 2.81,
})
