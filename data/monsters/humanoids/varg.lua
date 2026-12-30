-- ASSUMED(15.40): speed and how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Varg", {
	health = 5400, experience = 5630, speed = 190,
	outfit = { look = 1855 },
	race = "undead",
	corpse = 51539,

	bestiary = {
		number = 2665, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Norcferatu Dungeons, Norcferatu Fortress.",
	},

	distance = 4,

	says = { "GARRRR!", "WHOOOOO!", "<Drool>" },

	loot = {
		{ 3035, chance = 69.24, count = 31 }, -- platinum coin
		{ "onyx arrow", chance = 7.84, count = 3 },
		{ "ritual bone knife", chance = 6.14 },
		{ 281, chance = 4.56 }, -- giant shimmering pearl
		{ "bat wing", chance = 2.22, count = 2 },
		{ "vampire teeth", chance = 2.11 },
		{ "onyx chip", chance = 1.99, count = 3 },
		{ 51487, chance = 0.82 }, -- norcferatu talisman
		{ "batwing hat", chance = 0.18 },
	},

	resists = { physical = 5, energy = 10, fire = -5, ice = -5, holy = 5, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 380 } },
		{ element = "physical", damage = { 220, 400 }, chance = 18, range = 7, effect = "explosion hit", missile = "large rock" },
		{ element = "death", damage = { 200, 360 }, chance = 15, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "life drain", damage = { 180, 320 }, chance = 12, length = 6, effect = "blood" },
	},

	armor = 63, defense = 63, mitigation = 2.67,
})
