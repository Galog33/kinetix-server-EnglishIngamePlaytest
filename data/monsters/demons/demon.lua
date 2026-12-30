monster("Demon", {
	health = 8200, experience = 6000, speed = 128,
	outfit = { look = 35 },
	race = "fire",
	corpse = 5995,

	bestiary = {
		number = 35, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Hero Cave, Ferumbras' Citadel, Goroma, Ghostlands Warlock area unreachable, Liberty Bay hidden underground passage unreachable, Razachai, deep in Pits of Inferno (found in every throneroom except Verminor's), deep Formorgar Mines, Demon Forge, Alchemist Quarter, Magician Quarter, Chyllfroest, Oramond Dungeon, Abandoned Sewers, Hell Hub and Halls of Ascension.",
	},

	retarget = { every = 4, chance = 20 },
	steady = 70,

	says = { "Your soul will be mine!", "Your resistance is futile!" },
	shouts = { "CHAMEK ATH UTHUL ARAK!", "I SMELL FEEEEAAAAAR!", "MUHAHAHAHA!" },

	loot = {
		{ "platinum coin", chance = 90.54, count = 8 },
		{ "gold coin", chance = 60, count = 100 },
		{ "gold coin", chance = 60, count = 100 },
		{ "great spirit potion", chance = 25.4, count = 3 },
		{ "great mana potion", chance = 22.22, count = 3 },
		{ "demonic essence", chance = 20.1 },
		{ "demon horn", chance = 19.8 },
		{ "fire mushroom", chance = 19.66, count = 6 },
		{ "ultimate health potion", chance = 19.54, count = 3 },
		{ "assassin star", chance = 12.55, count = 10 },
		{ "small amethyst", chance = 10.2, count = 5 },
		{ "small topaz", chance = 10.2, count = 5 },
		{ "small ruby", chance = 9.94, count = 5 },
		{ "small emerald", chance = 9.69, count = 5 },
		{ "fire axe", chance = 4.03 },
		{ "talon", chance = 3.43 },
		{ 3039, chance = 2.89 }, -- red gem
		{ "orb", chance = 2.854 },
		{ 3098, chance = 2.55 }, -- ring of healing
		{ 3049, chance = 2.17 }, -- stealth ring
		{ "giant sword", chance = 1.98 },
		{ "ice rapier", chance = 1.98 },
		{ "golden sickle", chance = 1.44 },
		{ "purple tome", chance = 1.18 },
		{ "devil helmet", chance = 1.18 },
		{ "gold ring", chance = 1.05 },
		{ "demon shield", chance = 0.74 },
		{ "platinum amulet", chance = 0.68 },
		{ "might ring", chance = 0.547 },
		{ "mastermind shield", chance = 0.48 },
		{ "golden legs", chance = 0.44 },
		{ "magic plate armor", chance = 0.13 },
		{ 7393, chance = 0.09 }, -- demon trophy
		{ "demonrage sword", chance = 0.07 },
	},

	resists = { physical = 25, energy = 50, earth = 40, fire = 100, ["life drain"] = 100, drown = 100, ice = -12, holy = -12, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "mana drain", damage = { 0, 120 }, chance = 10, range = 7 },
		{ element = "fire", damage = { 150, 250 }, chance = 20, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 1, missile = "fire", aim = "target" },
		{ element = "life drain", damage = { 300, 480 }, chance = 10, length = 8, effect = "purple energy" },
		{ element = "energy", damage = { 210, 300 }, chance = 10, range = 1, missile = "energy" },
		{ slows = { by = 0.7, lasts = 30 }, chance = 15, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 44, defense = 55, mitigation = 2.76,
	defenses = {
		{ heals = { 80, 250 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},

	summons = {
		most = 1,
		{ "fire elemental", chance = 10 },
	},
})
