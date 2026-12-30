-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Crypt Mage", {
	health = 14000, experience = 14200, speed = 180,
	outfit = { look = 1905 },
	race = "undead",
	corpse = 52563,

	bestiary = {
		number = 2766, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Forsaken Crypt.",
	},

	says = { "Czchhh!", "Maaahhh!" },

	loot = {
		{ 3035, chance = 23.66, count = { 10, 20 } }, -- platinum coin
		{ "crystal coin", chance = 11.18 },
		{ "green crystal fragment", chance = 4.09, count = 4 },
		{ "green crystal shard", chance = 3.44, count = 4 },
		{ "skull staff", chance = 3.23 },
		{ "small emerald", chance = 2.58, count = 15 },
		{ "crystallized death", chance = 2.15 },
		{ "toe nails", chance = 1.94 },
		{ "spellbook of mind control", chance = 0.86 },
		{ "cryptic fossil", chance = 0.65 },
		{ "green gem", chance = 0.65, count = 3 },
		{ "necromantic core", chance = 0.65 },
	},

	resists = { death = -9 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "energy", damage = { 800, 1500 }, chance = 14, range = 7, radius = 3, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "ice", damage = { 650, 1200 }, chance = 16, length = 6, spread = 3, effect = "ice area" },
		{ element = "death", damage = { 600, 1150 }, chance = 14, range = 7, effect = "death area", missile = "sudden death" },
	},

	armor = 105, defense = 105, mitigation = 4.87,
})
