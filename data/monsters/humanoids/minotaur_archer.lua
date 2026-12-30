monster("Minotaur Archer", {
	health = 100, experience = 65, speed = 80,
	outfit = { look = 24 },
	corpse = 5982,
	mana = 390, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 24, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ancient Temple, way to Mintwallin, Folda Underground Cave, Outlaw Camp, Plains of Havoc, Kazordoon Minotaur Tower, Daramian Minotaur Pyramid, Deeper Fibula Dungeon (level 50+ to open the door), Hero Cave, Foreigner Quarter and Elvenbane.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Ruan Wihmpy!", "Kaplar!" },

	loot = {
		{ "gold coin", chance = 75.41, count = 30 },
		{ "crossbow", chance = 0.83 },
		{ "brass armor", chance = 0.53 },
		{ "scale armor", chance = 0.53 },
		{ "bolt", chance = 90.45, count = 20 },
		{ "meat", chance = 5 },
		{ "minotaur leather", chance = 1.9 },
		{ "piercing bolt", chance = 12.34, count = 4 },
		{ "broken crossbow", chance = 15.4 },
		{ "minotaur horn", chance = 1.99, count = 2 },
		{ "piece of archer armor", chance = 8.26 },
	},

	resists = { fire = 20, ice = -10, holy = 10, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "physical", damage = { 0, 80 }, chance = 40, range = 7, missile = "bolt" },
	},

	armor = 7, defense = 10, mitigation = 0.32,
})
