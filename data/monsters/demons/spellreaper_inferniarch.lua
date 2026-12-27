monster("Spellreaper Inferniarch", {
	health = 11800, experience = 8350, speed = 180,
	outfit = { look = 1792 },
	race = "fire",
	corpse = 49990,
	prey = false,

	bestiary = {
		number = 2599, class = "demon", kills = { 50, 500, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Azzilon Castle Catacombs.",
	},

	steady = 80,

	shouts = { "CHA..RAK!", "Garrr!" },

	loot = {
		{ "platinum coin", chance = 5, count = 34 },
		{ "wand of inferno", chance = 1.5 },
		{ "spellbook of mind control", chance = 0.3 },
		{ "spellreaper staff totem", chance = 1.5 },
		{ "small ruby", chance = 1.5, count = 4 },
		{ "prismatic quartz", chance = 1 },
		{ "demonic matter", chance = 4.761 },
		{ "fire mushroom", chance = 2 },
		{ "black pearl", chance = 1 },
		{ "demonic core essence", chance = 0.1 },
		{ "mummified demon finger", chance = 0.155 },
	},

	resists = { death = -15, earth = -15, physical = 10, ice = 10, energy = 100, ["life drain"] = 100, ["mana drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "energy", damage = { 150, 450 }, chance = 20, range = 4, effect = "energy hit", missile = "energy" },
	},

	armor = 74, defense = 15, mitigation = 2.13,
})
