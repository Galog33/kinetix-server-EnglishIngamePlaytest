-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Orclops Bloodbreaker", {
	health = 10300, experience = 8820, speed = 160,
	outfit = { look = 1854 },
	race = "undead",
	corpse = 51538,

	bestiary = {
		number = 2668, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Norcferatu Dungeons, Norcferatu Fortress.",
	},

	says = { "More ... blood!", "Giiiive meee bloood!", "Must ... crush ... bones!" },

	loot = {
		{ 3035, chance = 80.85, count = 43 }, -- platinum coin
		{ "orcish axe", chance = 8.54 },
		{ "orcish toothbrush", chance = 8.24 },
		{ "bone fibula", chance = 5.73 },
		{ "bone toothpick", chance = 4.74 },
		{ "bloodshot giant eye", chance = 4.59 },
		{ "green crystal shard", chance = 4 },
		{ "green gem", chance = 3.41 },
		{ "vampire teeth", chance = 1.28 },
		{ "berserk potion", chance = 1.23 },
		{ 51487, chance = 0.74 }, -- norcferatu talisman
		{ "stone skin amulet", chance = 0.44 },
		{ "war drum", chance = 0.39 },
		{ "bast skirt", chance = 0.0494 },
	},

	resists = { physical = 5, fire = -10, ice = -5, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 700 } },
		{ element = "life drain", damage = { 500, 1200 }, chance = 14, radius = 3, effect = "blood" },
		{ element = "physical", damage = { 300, 650 }, chance = 15, length = 4, spread = 3, effect = "groundshaker" },
	},

	armor = 68, defense = 68, mitigation = 3.26,
})
