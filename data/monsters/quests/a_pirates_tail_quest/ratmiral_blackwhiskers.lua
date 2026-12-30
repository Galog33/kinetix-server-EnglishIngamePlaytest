monster("Ratmiral Blackwhiskers", {
	description = "Ratmiral Blackwhiskers",
	health = 220000, experience = 50000, speed = 115,
	outfit = { look = 1377 },
	corpse = 35846,
	reward_boss = true,

	boss = { number = 2006, rank = "archfoe" },

	prefers = { nearest = 100 },
	steady = 70,

	loot = {
		{ 3043, count = 3 }, -- crystal coin
		{ 3035, chance = 55, count = 39 }, -- platinum coin
		{ 7642, chance = 40, count = 19 }, -- great spirit potion
		{ 7643, chance = 40, count = 19 }, -- ultimate health potion
		{ 239, chance = 30, count = 19 }, -- great health potion
		{ 238, chance = 30, count = 19 }, -- great mana potion
		{ 23373, chance = 25, count = 19 }, -- ultimate mana potion
		{ 7440, chance = 22, count = 9 }, -- mastermind potion
		{ 49271, chance = 22, count = 9 }, -- transcendence potion
		{ 7443, chance = 20, count = 9 }, -- bullseye potion
		{ 35572, chance = 17, count = { 3, 102 } }, -- pirate coin
		{ 7439, chance = 16, count = 9 }, -- berserk potion
		{ 35613, chance = 8 }, -- ratmiral's hat
		{ 35571, chance = 7.14 }, -- small treasure chest
		{ 35578, chance = 6.25 }, -- tiara
		{ 35579, chance = 3.57 }, -- golden dustbin
		{ "golden skull", chance = 2.83, count = 5 },
		{ 32626, chance = 2.68 }, -- amber
		{ 35581, chance = 2.68 }, -- golden cheese wedge
		{ 35595, chance = 2.68 }, -- soap
		{ 35695, chance = 1.79 }, -- scrubbing brush
		{ 35614, chance = 0.89 }, -- cheesy membership card
		{ 35523, chance = 0.89 }, -- exotic amulet
		{ 35515, chance = 0.89 }, -- throwing axe
		{ 35517, chance = 0.89 }, -- bast legs
		{ 35516, chance = 0.89 }, -- exotic legs
		{ 50186, chance = 0.89 }, -- jungle survivor legs
		{ 35518, chance = 0.89 }, -- jungle bow
		{ 35524, chance = 0.89 }, -- jungle quiver
		{ 35514, chance = 0.89 }, -- jungle flail
		{ 35521, chance = 0.89 }, -- jungle rod
		{ 35522, chance = 0.89 }, -- jungle wand
		{ 35519, chance = 0.89 }, -- makeshift boots
		{ 35520, chance = 0.89 }, -- make-do boots
	},

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 270, 500 } },
		{ element = "physical", damage = { 300, 600 }, chance = 40, range = 7, missile = "whirling club" },
		{ element = "life drain", damage = { 300, 600 }, chance = 40, radius = 4, effect = "red magic" },
		{ element = "life drain", damage = { 600, 1000 }, chance = 30, length = 4, effect = "purple sound" },
	},

	armor = 82, defense = 60,

	summons = {
		most = 4,
		{ "elite pirat", every = 1, chance = 30 },
	},
})
