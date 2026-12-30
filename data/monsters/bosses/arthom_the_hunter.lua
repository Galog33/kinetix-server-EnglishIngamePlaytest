-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Adventurer.
monster("Arthom The Hunter", {
	description = "Arthom The Hunter",
	health = 500, experience = 550, speed = 53,
	outfit = { look = 129, head = 96, body = 97, legs = 61, feet = 122 },
	corpse = 18034,
	prey = false,

	boss = { number = 1128, rank = "nemesis" },

	distance = 4, flees_below = 80, avoids = { "fire", "energy", "poison" },

	loot = {
		{ "platinum coin", count = 2 },
		{ "hunter's quiver" },
		{ 7364, chance = 47.2, count = 10 }, -- sniper arrow
		{ "poison arrow", chance = 30.2, count = 10 },
		{ "small ruby", chance = 24.5, count = 3 },
		{ "small diamond", chance = 24.5, count = 3 },
		{ 3449, chance = 11.3, count = 8 }, -- burst arrow
		{ 3447, chance = 11.3, count = { 2, 10 } }, -- arrow
		{ "bow", chance = 9.43 },
		{ "sniper gloves", chance = 7.55 },
		{ "dragon necklace", chance = 5.66 },
		{ "talon", chance = 3.77 },
		{ "dark armor", chance = 3.77 },
		{ 7400, chance = 1.89 }, -- lion trophy
	},

	resists = { physical = -10, holy = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 60 } },
		{ element = "physical", damage = { 0, 150 }, chance = 35, range = 7, effect = "hit area", missile = "arrow" },
	},

	armor = 8, defense = 8, mitigation = 0.44,
})
