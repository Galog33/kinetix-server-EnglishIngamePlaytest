monster("Death Dragon", {
	health = 8350, experience = 350, speed = 165,
	outfit = { look = 231 },
	race = "undead",

	retarget = { every = 2, chance = 5 },
	flees_below = 700,
	events = { "DeathDragon" },

	loot = {
		{ 6499, chance = 14.58 }, -- demonic essence
		{ 3031, count = 198 }, -- gold coin
		{ 239, chance = 23.74, count = 3 }, -- great health potion
		{ 238, chance = 25.66, count = 3 }, -- great mana potion
		{ 5925, chance = 14.58 }, -- hardened bone
		{ 3035, chance = 49.79, count = 5 }, -- platinum coin
		{ 9058, chance = 1.63 }, -- gold ingot
		{ 10316, chance = 32.26 }, -- unholy bone
		{ 3061, chance = 1.14 }, -- life crystal
		{ 7430, chance = 4.29 }, -- dragonbone staff
		{ 3342, chance = 1.63 }, -- war axe
		{ 7368, chance = 24.63, count = 5 }, -- assassin star
		{ 3450, chance = 15.72, count = 15 }, -- power bolt
		{ 3360, chance = 0.85 }, -- golden armor
		{ 10438, chance = 0.85 }, -- spellweaver's robe
		{ 3370, chance = 4.93 }, -- knight armor
		{ 8057, chance = 0.5 }, -- divine plate
		{ 8061, chance = 0.53 }, -- skullcracker armor
		{ 3027, chance = 21.29, count = 2 }, -- black pearl
		{ 3029, chance = 27.61, count = 2 }, -- small sapphire
		{ 3041, chance = 1.17 }, -- blue gem
		{ 3392, chance = 0.92 }, -- royal helmet
		{ 6299, chance = 1.95 }, -- death ring
		{ 2903, chance = 5.04 }, -- golden mug
	},

	resists = { ice = 1, holy = -1, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 150, attack = 60 },
		{ element = "earth", damage = { 100, 400 }, chance = 9, range = 7, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "life drain", damage = { 100, 400 }, chance = 9, range = 7, radius = 4, effect = "death area", missile = "death", aim = "target" },
		{ element = "physical", damage = { 0, 615 }, chance = 11, range = 7, effect = "death area", missile = "death" },
		{ "undead dragon curse", chance = 9 },
		{ element = "life drain", damage = { 200, 700 }, chance = 9, length = 8, spread = 3, effect = "red magic" },
		{ element = "death", damage = { 400, 550 }, chance = 9, length = 8, spread = 3, effect = "small clouds" },
	},

	armor = 45, defense = 63,
	defenses = {
		{ heals = { 200, 250 }, chance = 15, effect = "red magic" },
	},
})
