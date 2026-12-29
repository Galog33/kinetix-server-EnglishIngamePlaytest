monster("Megasylvan Yselda", {
	description = "Megasylvan Yselda",
	health = 32000, experience = 19900, speed = 0,
	outfit = { item = 36928 },
	corpse = 36929,
	reward_boss = true, pushes_items = false,

	boss = { number = 2114, rank = "archfoe" },

	prefers = { nearest = 100 },
	steady = 70,

	says = { "What are you... doing!" },

	loot = {
		{ 3035, count = 9 }, -- platinum coin
		{ 8010, count = 5 }, -- potato
		{ 23375, chance = 57.14, count = 33 }, -- supreme health potion
		{ 23373, chance = 57.14, count = 31 }, -- ultimate mana potion
		{ 23374, chance = 30, count = 11 }, -- ultimate spirit potion
		{ 7443, chance = 22.86, count = { 4, 19 } }, -- bullseye potion
		{ 7439, chance = 21.43, count = 16 }, -- berserk potion
		{ 3041, chance = 18.57 }, -- blue gem
		{ 7440, chance = 17.14, count = { 4, 19 } }, -- mastermind potion
		{ 49271, chance = 17.14, count = 15 }, -- transcendence potion
		{ 3038, chance = 17.14, count = 2 }, -- green gem
		{ 3036, chance = 15.71, count = 2 }, -- violet gem
		{ 3039, chance = 14.29, count = 2 }, -- red gem
		{ 30060, chance = 11.43 }, -- giant emerald
		{ 3037, chance = 10 }, -- yellow gem
		{ 3043, chance = 8.57 }, -- crystal coin
		{ 36809, chance = 4.29 }, -- curl of hair
		{ 14112, chance = 4.29 }, -- bar of gold
		{ 814, chance = 2.86 }, -- terra amulet
		{ 3065, chance = 2.86 }, -- terra rod
		{ 830, chance = 2.86 }, -- terra hood
		{ 36811, chance = 1.43 }, -- megasylvan sapling
		{ 36808, chance = 1.43 }, -- old royal diary
		{ 812, chance = 1.43 }, -- terra legs
		{ 811, chance = 1.43 }, -- terra mantle
		{ 32623, chance = 1.2 }, -- giant topaz
	},

	resists = { physical = 85, energy = 80, earth = 90, fire = 60, ice = 90, death = 70 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 270, 500 } },
		{ "earth beammy", damage = { 400, 900 }, chance = 50 },
		{ element = "death", damage = { 400, 800 }, chance = 50, range = 5, effect = "death area", missile = "sudden death" },
		{ element = "physical", damage = { 400, 800 }, chance = 50, radius = 5, effect = "groundshaker" },
		{ "mana leechmy", damage = { 100, 400 }, chance = 50 },
	},

	armor = 82, defense = 60,

	summons = {
		most = 1,
		{ "Carnisylvan Sapling", chance = 70 },
	},
})
