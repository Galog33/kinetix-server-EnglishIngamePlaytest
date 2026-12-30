-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Roast Pork", {
	health = 420, experience = 280, speed = 90,
	outfit = { look = 1256 },
	corpse = 32113,
	mana = 300, summonable = true, illusionable = true, pushable = true, pushes_items = false, prey = false,

	bestiary = {
		number = 1855, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Orcsoberfest Island.",
	},

	flees_below = 15, avoids = { "energy", "poison" },

	loot = {
		{ "meat", chance = 15.34, count = 10 },
		{ 3582, chance = 10.16, count = 20 }, -- ham
		{ 22187, chance = 4.97, count = 10 }, -- roasted meat
		{ "beer tap", chance = 1.9 },
		{ "leberkassemmel", chance = 0.08 },
	},

	resists = { earth = -10, fire = 100, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "fire", damage = { 35, 70 }, chance = 20, range = 1, effect = "fire attack" },
		{ element = "fire", damage = { 30, 100 }, chance = 15, length = 4, effect = "fire area" },
	},

	armor = 28, defense = 28, mitigation = 1.22,
})
