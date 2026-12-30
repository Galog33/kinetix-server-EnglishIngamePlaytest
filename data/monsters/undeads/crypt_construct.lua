-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Crypt Construct", {
	health = 25000, experience = 19730, speed = 240,
	outfit = { look = 1887 },
	race = "undead",
	corpse = 52563,

	bestiary = {
		number = 2760, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Forgotten Crypt, Unhallowed Crypt.",
	},

	loot = {
		{ "crystal coin", chance = 42.92 },
		{ "cyan crystal fragment", chance = 7.15, count = 4 },
		{ "blue crystal shard", chance = 5.74, count = 4 },
		{ "small sapphire", chance = 5.27, count = 15 },
		{ "crystallized death", chance = 4.48 },
		{ "toe nails", chance = 3.08 },
		{ "cluster of crystallized death", chance = 1.85 },
		{ "blue gem", chance = 1.45, count = 4 },
		{ "amber staff", chance = 0.8 },
		{ "amber with a bug", chance = 0.54 },
		{ "fetid heart", chance = 0.23 },
		{ "amber with a dragonfly", chance = 0.14 },
	},

	resists = { physical = -6, energy = 18, earth = -9, fire = -6, ice = 12, holy = 8, death = 8 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 } },
		{ element = "energy", damage = { 900, 1350 }, chance = 16, length = 6, spread = 3, effect = "energy area" },
		{ element = "ice", damage = { 850, 1300 }, chance = 14, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "physical", damage = { 800, 1250 }, chance = 12, radius = 4, effect = "stones" },
	},

	armor = 100, defense = 100, mitigation = 5.36,
	defenses = {
		{ heals = { 700, 1000 }, chance = 10, effect = "blue magic" },
	},
})
