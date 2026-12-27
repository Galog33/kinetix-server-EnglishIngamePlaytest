monster("Troll Champion", {
	health = 75, experience = 40, speed = 69,
	outfit = { look = 281 },
	corpse = 861,
	mana = 350, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 392, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Edron Troll-Goblin Peninsula, Ab'dendriel Shadow Caves, Thais South-East Troll Caves, Dusalk's Troll Clan Cave, Island of Destiny in Paladin's guild.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15, steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Meee maity!", "Grrrr", "Whaaaz up!?", "Gruntz!", "Groar" },

	loot = {
		{ "gold coin", chance = 64, count = 12 },
		{ "silver amulet", chance = 0.23 },
		{ "spear", chance = 25 },
		{ "studded club", chance = 5.45 },
		{ 3412, chance = 6 }, -- wooden shield
		{ "arrow", chance = 5.45, count = 5 },
		{ "leather boots", chance = 9 },
		{ "meat", chance = 9.65 },
		{ "bunch of troll hair", chance = 3 },
		{ "trollroot", chance = 0.75 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 35 } },
	},

	armor = 10, defense = 20, mitigation = 0.28,
})
