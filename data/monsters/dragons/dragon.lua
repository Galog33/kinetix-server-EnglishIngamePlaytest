monster("Dragon", {
	health = 1000, experience = 700, speed = 86,
	outfit = { look = 34 },
	corpse = 5973,
	illusionable = true,

	bestiary = {
		number = 34, class = "dragon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Thais Ancient Temple, Darashia Dragon Lair, Mount Sternum Dragon Cave, Mintwallin, deep in Fibula Dungeon, Kazordoon Dragon Lair (near Dwarf Bridge), Plains of Havoc, Elven Bane castle, Maze of Lost Souls, southern cave and dragon tower in Shadowthorn, Orc Fortress, Venore Dragon Lair, Pits of Inferno, Behemoth Quest room in Edron, Hero Cave, deep Cyclopolis, Edron Dragon Lair, Goroma, Ankrahmun Dragon Lairs, Draconia, Dragonblaze Peaks, some Ankrahmun Tombs, underground of Fenrock (on the way to Beregar), Krailos Steppe and Crystal Lakes.",
	},

	flees_below = 300, steady = 80,
	events = { "TheGreatDragonHuntDeath", "TheFirstDragonDragonTaskDeath" },

	shouts = { "FCHHHHH", "GROOAAARRR" },

	loot = {
		{ "gold coin", chance = 89.92, count = 102 },
		{ "dragon ham", chance = 66.27, count = 2 },
		{ "steel shield", chance = 15.65 },
		{ "dragon's tail", chance = 9.68 },
		{ "crossbow", chance = 9.12 },
		{ 3449, chance = 8.06, count = 10 }, -- burst arrow
		{ "longsword", chance = 3.83 },
		{ "steel helmet", chance = 3.49 },
		{ "broadsword", chance = 2.7 },
		{ "plate legs", chance = 2.029 },
		{ "double axe", chance = 1.58 },
		{ "strong health potion", chance = 1.13 },
		{ "green dragon leather", chance = 1.07 },
		{ "green dragon scale", chance = 1.01 },
		{ "wand of inferno", chance = 0.56 },
		{ "small diamond", chance = 0.45 },
		{ "serpent sword", chance = 0.23 },
		{ "dragon hammer", chance = 0.23 },
		{ "dragonbone staff", chance = 0.17 },
		{ "life crystal", chance = 0.17 },
		{ "dragon shield", chance = 0.11 },
	},

	resists = { energy = 20, earth = 80, fire = 100, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 } },
		{ element = "fire", damage = { 60, 140 }, chance = 15, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 100, 170 }, chance = 10, length = 8, spread = 3, effect = "fire area" },
	},

	armor = 25, defense = 30, mitigation = 0.99,
	defenses = {
		{ heals = { 40, 70 }, chance = 15, effect = "blue magic" },
	},
})
