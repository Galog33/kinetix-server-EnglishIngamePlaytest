monster("Faceless Bane", {
	description = "Faceless Bane",
	health = 35000, experience = 20000, speed = 125,
	outfit = { look = 1119, body = 2, legs = 95, feet = 97 },
	corpse = 30013,
	reward_boss = true,

	boss = { number = 1727, rank = "archfoe" },

	retarget = { every = 4, chance = 20 },
	avoids = { "fire" },

	loot = {
		{ "platinum coin", chance = 83.33, count = 19 },
		{ "dagger", chance = 48.25 },
		{ "small sapphire", chance = 33.33, count = 4 },
		{ "terra rod", chance = 22.81 },
		{ "ice rapier", chance = 18.42 },
		{ 3039, chance = 16.67 }, -- red gem
		{ "crowbar", chance = 16.67 },
		{ "red crystal fragment", chance = 16.67 },
		{ "spear", chance = 16.67, count = 3 },
		{ "cyan crystal fragment", chance = 13.16 },
		{ "twin hooks", chance = 13.16 },
		{ "knife", chance = 12.28 },
		{ "life crystal", chance = 10.53 },
		{ "hailstorm rod", chance = 9.65 },
		{ "gold ingot", chance = 8.33 },
		{ "green gem", chance = 8.33 },
		{ "snakebite rod", chance = 7.02 },
		{ "moonlight rod", chance = 5.26 },
		{ "green crystal shard", chance = 4.39 },
		{ "yellow gem", chance = 3.86 },
		{ "underworld rod", chance = 3.51 },
		{ "blue gem", chance = 2.63 },
		{ "lightning pendant", chance = 2.63 },
		{ "necrotic rod", chance = 2.63 },
		{ "orb", chance = 2.63 },
		{ "strange talisman", chance = 2.63 },
		{ "violet crystal shard", chance = 2.63 },
		{ "flash arrow", chance = 1.8 },
		{ "dream blossom staff", chance = 1.75 },
		{ "ectoplasmic shield", chance = 1.75 },
		{ 30344, chance = 1.75 }, -- enchanted pendulet
		{ "spirit guide", chance = 1.75 },
		{ "violet gem", chance = 1.75 },
		{ "book backpack", chance = 0.88 },
		{ 282, chance = 0.88 }, -- giant shimmering pearl
		{ "hexagonal ruby", chance = 0.88 },
		{ "springsprout rod", chance = 0.88 },
		{ "wand of everblazing", chance = 0.88 },
		{ "combat knife", chance = 0.21 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, fire = -20, death = 50 },
	reflects = { death = 90 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 575 } },
		{ element = "fire", damage = { 350, 500 }, chance = 65, radius = 3, effect = "fire area", missile = "fire" },
		{ element = "death", damage = { 335, 450 }, chance = 45, radius = 4, effect = "death area", missile = "sudden death" },
		{ element = "physical", damage = { 330, 380 }, chance = 25, length = 7, effect = "explosion" },
		{ element = "fire", damage = { 300, 410 }, chance = 35, range = 4, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "energy", damage = { 385, 535 }, chance = 20, range = 4, radius = 1, effect = "energy area", missile = "energy", aim = "target" },
	},

	armor = 10, defense = 5,
})
