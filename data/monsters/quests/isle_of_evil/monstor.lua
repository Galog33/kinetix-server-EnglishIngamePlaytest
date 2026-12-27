monster("Monstor", {
	description = "Monstor",
	health = 960, experience = 575, speed = 175,
	outfit = { look = 244 },
	corpse = 6335,
	reward_boss = true,

	boss = { number = 568, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },

	shouts = { "NO ARMY ME STOPPING! GRARR!", "ME DESTROY CITY! GROAR!", "WHARR! MUST ... KIDNAP WOMEN!" },

	loot = {
		{ 9381, chance = 1 }, -- helmet of ultimate terror
		{ 9386, chance = 1 }, -- farmer's avenger
		{ 9380, chance = 1 }, -- shield of care
		{ 9396, chance = 1 }, -- incredible mumpiz slayer
	},

	resists = { physical = 20, energy = -7, earth = 30, fire = 50, ["life drain"] = 100, ice = 10, holy = -3 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 167 }, every = 1.2 },
		{ element = "life drain", damage = { 66, 85 }, chance = 30, length = 6, spread = 3, effect = "green magic" },
	},

	armor = 15, defense = 15, mitigation = 0.5,
	defenses = {
		{ heals = { 90, 200 }, chance = 30, effect = "burning" },
	},

	summons = {
		most = 3,
		{ "Acid Blob", every = 4, chance = 40 },
	},
})
