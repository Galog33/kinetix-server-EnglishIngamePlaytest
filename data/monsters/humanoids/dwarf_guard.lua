monster("Dwarf Guard", {
	health = 245, experience = 165, speed = 103,
	outfit = { look = 70 },
	corpse = 6013,
	mana = 650, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 70, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Kazordoon Dwarf Mines, Dwacatra, Ferngrims Gate, Cyclopolis, Mount Sternum Undead Cave, Stonehome Rotworm cave (near Edron), Maze of Lost Souls, Tiquanda Dwarf Cave, Beregar, Cormaya Dwarf Cave.",
	},

	prefers = { nearest = 70, most_harmful = 20, random = 10 },
	avoids = { "fire", "energy", "poison" },

	says = { "Hail Durin!" },

	loot = {
		{ "gold coin", chance = 40, count = 30 },
		{ "small amethyst", chance = 0.14 },
		{ 3092, chance = 0.19 }, -- axe ring
		{ "double axe", chance = 0.6 },
		{ "battle hammer", chance = 4 },
		{ "steel helmet", chance = 1.6 },
		{ "scale armor", chance = 9.2 },
		{ "battle shield", chance = 6 },
		{ "leather boots", chance = 40 },
		{ "white mushroom", chance = 55, count = 2 },
		{ "iron ore", chance = 0.51 },
		{ "health potion", chance = 0.38 },
		{ 12600, chance = 0.28 }, -- coal
	},

	resists = { physical = 20, earth = 20, fire = -5, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 140 } },
	},

	armor = 15, defense = 30, mitigation = 1.61,
})
