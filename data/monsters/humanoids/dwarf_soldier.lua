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
		{ "bolt", chance = 40, count = 7 },
		{ "white mushroom", chance = 40, count = 2 },
		{ "gold coin", chance = 28, count = 12 },
		{ "soldier helmet", chance = 12 },
		{ 3457, chance = 10 }, -- shovel
		{ "chain armor", chance = 8 },
		{ "piercing bolt", chance = 4, count = 3 },
		{ "crossbow", chance = 3 },
		{ "dwarven shield", chance = 3 },
		{ "battle axe", chance = 2.5 },
		{ "iron ore", chance = 0.3 },
		{ 3092, chance = 0.12 }, -- axe ring
	},

	resists = { earth = 10, fire = -5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 70 } },
		{ element = "physical", damage = { 0, 60 }, chance = 10, range = 7, missile = "bolt" },
	},

	armor = 9, defense = 15, mitigation = 0.8,
})
