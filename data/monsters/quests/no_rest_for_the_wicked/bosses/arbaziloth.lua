monster("Arbaziloth", {
	description = "Arbaziloth",
	health = 360000, experience = 500000, speed = 160,
	outfit = { look = 1798 },
	race = "fire",
	corpse = 50029,
	reward_boss = true,

	boss = { number = 2594, rank = "archfoe" },

	retarget = { every = 5, chance = 40 },

	shouts = {
		"I am superior!",
		"You are mad to challange a demon prince!",
		"You can't stop me or my plans!",
		"Pesky humans!",
		"This insolence!",
		"Nobody can stop me!",
		"All will have to bow to me!",
		"With this power I can crush everyone!",
		"All that energy is mine!",
		"Face the power of hell!",
		"AHHH! THE POWER!!",
	},

	loot = {
		{ "crystal coin", chance = 5, count = 3 },
		{ "platinum coin", chance = 5, count = { 50, 100 } },
		{ "strong mana potion", chance = 3.5, count = { 11, 20 } },
		{ "great mana potion", chance = 3, count = { 2, 15 } },
		{ "great spirit potion", chance = 2.9, count = 6 },
		{ "ultimate mana potion", chance = 3, count = { 20, 40 } },
		{ "ultimate health potion", chance = 3.5, count = { 10, 20 } },
		{ "supreme health potion", chance = 2.9, count = { 5, 10 } },
		{ "ultimate spirit potion", chance = 3.5, count = { 2, 14 } },
		{ "blue gem", chance = 2.9, count = 2 },
		{ 3039, chance = 2.5, count = 2 }, -- red gem
		{ "yellow gem", chance = 2, count = 2 },
		{ 6299, chance = 1.9 }, -- death ring
		{ "devil helmet", chance = 1.8 },
		{ "fire axe", chance = 1.7 },
		{ "fire sword", chance = 1.6 },
		{ "giant sword", chance = 1.5 },
		{ "gold ring", chance = 1.4 },
		{ "golden sickle", chance = 1.3 },
		{ "ice rapier", chance = 1.2 },
		{ 3052, chance = 1.15 }, -- life ring
		{ "magma amulet", chance = 1.1 },
		{ "magma legs", chance = 1.05 },
		{ 3048, chance = 1.89 }, -- might ring
		{ "platinum amulet", chance = 1 },
		{ "purple tome", chance = 1 },
		{ 3098, chance = 1.3 }, -- ring of healing
		{ "silver amulet", chance = 1 },
		{ "skull staff", chance = 1 },
		{ "spellweaver's robe", chance = 1.3 },
		{ "stone skin amulet", chance = 0.9 },
		{ "strange helmet", chance = 1 },
		{ "underworld rod", chance = 1.6 },
		{ "wand of inferno", chance = 1.6 },
		{ "arbaziloth shoulder piece", chance = 0.9 },
		{ "demon shield", chance = 0.9 },
		{ "demonbone amulet", chance = 0.9 },
		{ "demonrage sword", chance = 0.9 },
		{ "giant amethyst", chance = 0.9 },
		{ "giant emerald", chance = 0.9 },
		{ "giant ruby", chance = 0.9 },
		{ "giant sapphire", chance = 0.9 },
		{ "golden legs", chance = 0.9 },
		{ "magic plate armor", chance = 0.9 },
		{ "demon claws", chance = 0.1 }, -- first addon fiend slayer
		{ 50061, chance = 0.1 }, -- demon skull second addon fiend slayer
		{ "demon in a green box", chance = 0.09 }, -- primal demonosaur mount
		{ "inferniarch arbalest", chance = 0.1 },
		{ "inferniarch battleaxe", chance = 0.1 },
		{ "inferniarch blade", chance = 0.1 },
		{ "inferniarch bow", chance = 0.1 },
		-- { name = "inferniarch claws", chance = 100 }, -- monk item, not implemented
		{ "inferniarch flail", chance = 0.1 },
		{ "inferniarch greataxe", chance = 0.1 },
		{ "inferniarch rod", chance = 0.1 },
		{ "inferniarch slayer", chance = 0.1 },
		{ "inferniarch wand", chance = 0.1 },
		{ "inferniarch warhammer", chance = 0.1 },
		{ "maliceforged helmet", chance = 0.1 },
		{ "hellstalker visor", chance = 0.1 },
		{ "dreadfire headpiece", chance = 0.1 },
		{ "demonfang mask", chance = 0.1 },
		-- { name = "demon mengu", chance = 300 }, -- monk item, not implemented
	},

	resists = { fire = 15, death = 20, ice = 20, physical = 30, ["life drain"] = 100, ["mana drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1520, 2000 } },
	},

	armor = 80, defense = 145, mitigation = 2.45,
	defenses = {
		{ heals = { 200, 600 }, chance = 5, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Overcharged Demon", chance = 12 },
	},
})
