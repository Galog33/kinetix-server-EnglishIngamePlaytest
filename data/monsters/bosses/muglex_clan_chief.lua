-- ASSUMED(15.40): how it attacks, its speed, armor, like the Goblin Scavenger.
monster("Muglex Clan Chief", {
	description = "Muglex Clan Chief",
	health = 100, experience = 175, speed = 66,
	outfit = { look = 297 },
	corpse = 6002,
	pushes_items = false, prey = false,

	says = {
		"Die, you intruder!",
		"You belong to us now!",
	},

	loot = {
		{ "gold coin", count = { 13, 50 } },
		{ "health potion", chance = 50, count = 2 },
		{ 3578, chance = 20.7, count = 3 }, -- fish
		{ "mana potion", chance = 17.1, count = 3 },
		{ "spear", chance = 15.9, count = 3 },
		{ "mace", chance = 12.2 },
		{ 3059, chance = 7.32 }, -- spellbook
		{ "wand of vortex", chance = 7.32 },
		{ 51760, chance = 6.1 }, -- refined bow
		{ "mage hat", chance = 6.1 },
		{ 3003, chance = 6.1 }, -- rope
		{ "ranger legs", chance = 4.88 },
		{ "longsword", chance = 2.44 },
		{ "harmony amulet", chance = 1.22 },
		{ "steel shield", chance = 1.22 },
		{ "snakebite rod", chance = 1.22 },
		{ "brass legs", chance = 1.22 },
	},

	resists = { energy = 20, earth = -10, holy = 20, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "physical", damage = { 0, 20 }, chance = 20, range = 7, effect = "hit area", missile = "small stone" },
	},

	armor = 7, defense = 7, mitigation = 0.35,
})
