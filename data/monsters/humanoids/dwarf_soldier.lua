monster("Dwarf Soldier", {
	health = 135, experience = 70, speed = 88,
	outfit = { look = 71 },
	corpse = 6014,
	mana = 360, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 71, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Kazordoon Dwarf Mines, Cyclopolis, Dwacatra, Ferngrims Gate, Dwarf Bridge, Mount Sternum Undead Cave, Beregar, Tiquanda Dwarf Cave, Cormaya Dwarf Cave.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Hail Durin!" },

	loot = {
		{ "gold coin", chance = 28, count = 12 },
		{ 3092, chance = 0.12 }, -- axe ring
		{ "battle axe", chance = 2.5 },
		{ "crossbow", chance = 3 },
		{ "chain armor", chance = 8 },
		{ "soldier helmet", chance = 12 },
		{ "dwarven shield", chance = 3 },
		{ "bolt", chance = 40, count = 7 },
		{ 3457, chance = 10 }, -- shovel
		{ "white mushroom", chance = 40, count = 3 },
		{ "iron ore", chance = 0.3 },
		{ "piercing bolt", chance = 4, count = 3 },
	},

	resists = { earth = 10, fire = -5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 70 } },
		{ element = "physical", damage = { 0, 60 }, chance = 10, range = 7, missile = "bolt" },
	},

	armor = 9, defense = 15, mitigation = 0.51,
})
