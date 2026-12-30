monster("Spellreaper Inferniarch", {
	health = 11800, experience = 8350, speed = 180,
	outfit = { look = 1792 },
	race = "fire",
	corpse = 49990,

	bestiary = {
		number = 2599, class = "demon", kills = { 50, 500, 2500 }, points = 50, stars = 4,
		places = "Azzilon Castle Catacombs.",
	},

	steady = 80,

	shouts = { "CHA..RAK!", "Garrr!" },

	loot = {
		{ "platinum coin", chance = 100, count = 34 },
		{ "fire mushroom", chance = 6.57 },
		{ "small ruby", chance = 5.74, count = 4 },
		{ "demonic core essence", chance = 3.13 },
		{ "prismatic quartz", chance = 2.91 },
		{ "black pearl", chance = 2.84 },
		{ "wand of inferno", chance = 1.5 },
		{ "mummified demon finger", chance = 0.909 },
		{ "spellbook of mind control", chance = 0.698 },
		{ "demonic matter", chance = 0.653 },
		{ "spellreaper staff totem", chance = 0.571 },
	},

	resists = { physical = 10, energy = 100, earth = -15, fire = -5, ["life drain"] = 100, ["mana drain"] = 100, ice = 10, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "energy", damage = { 150, 450 }, chance = 20, range = 4, effect = "energy hit", missile = "energy" },
	},

	armor = 74, defense = 15, mitigation = 3.4,
})
