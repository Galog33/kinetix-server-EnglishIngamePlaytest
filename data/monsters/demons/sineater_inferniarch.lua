monster("Sineater Inferniarch", {
	health = 9150, experience = 6750, speed = 160,
	outfit = { look = 1795 },
	race = "fire",
	corpse = 50002,
	prey = false,

	bestiary = {
		number = 2602, class = "demon", kills = { 50, 500, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Azzilon Castle.",
	},

	steady = 80,

	shouts = { "Kah ... Thul... GROAR!", "Bahrrr... Bharush!" },

	loot = {
		{ "platinum coin", chance = 5, count = 25 },
		{ "small ruby", chance = 4.761, count = 2 },
		{ "demonic core essence", chance = 0.1 },
		{ "demonic matter", chance = 4.761 },
		{ "great mana potion", chance = 2.846 },
		{ 36706, chance = 0.9 }, -- red gem
		{ "sineater wing", chance = 1 },
		{ "mummified demon finger", chance = 0.155 },
		{ "ruby necklace", chance = 1.052 },
		{ "wand of defiance", chance = 1.846 },
		{ "wooden spellbook", chance = 0.628 },
	},

	resists = { energy = -10, physical = -5, holy = -5, ice = -5, death = 10, fire = 100, ["life drain"] = 100, ["mana drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "fire", damage = { 100, 500 }, chance = 17, range = 4, radius = 4, effect = "fire area", missile = "fire", aim = "target" }, -- great fireball
		{ "big death wave", damage = { 150, 450 }, every = 3.5, chance = 25 },
		{ element = "death", damage = { 150, 450 }, every = 3, chance = 15, range = 1, effect = "big scratch" },
		{ leaves = "fire field", chance = 10, range = 4, radius = 1, missile = "fire", aim = "target" },
	},

	armor = 68, defense = 15, mitigation = 1.94,
	defenses = {
		{ heals = { 100, 350 }, chance = 5, effect = "blue magic" },
	},
})
