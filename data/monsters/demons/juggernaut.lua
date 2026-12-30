monster("Juggernaut", {
	health = 18000, experience = 11200, speed = 170,
	outfit = { look = 244 },
	corpse = 6335,

	bestiary = {
		number = 296, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Deep in Pits of Inferno (Apocalypse's throne room), The Dark Path, The Blood Halls, The Vats, The Hive, The Shadow Nexus, a room deep in Formorgar Mines, Roshamuul Prison, Oramond Dungeon, Grounds of Destruction and Halls of Ascension.",
	},

	steady = 60,
	avoids = { "energy" },

	shouts = { "RAAARRR!", "GRRRRRR!", "WAHHHH!" },

	loot = {
		{ "gold coin", count = 199 },
		{ "platinum coin", count = 15 },
		{ "ham", chance = 60, count = 8 },
		{ "demonic essence", chance = 45.333 },
		{ "great mana potion", chance = 35, count = 3 },
		{ "soul orb", chance = 33.333 },
		{ "great health potion", chance = 32, count = 3 },
		{ "flask of demonic blood", chance = 25, count = 4 },
		{ "assassin star", chance = 25, count = 10 },
		{ "small diamond", chance = 20.6, count = 5 },
		{ "small ruby", chance = 20, count = 4 },
		{ "small emerald", chance = 20, count = 5 },
		{ "small amethyst", chance = 18.5, count = 5 },
		{ "small topaz", chance = 18.4, count = 5 },
		{ "onyx arrow", chance = 15.4, count = 15 },
		{ 3039, chance = 13.85 }, -- red gem
		{ 281, chance = 8.92 }, -- giant shimmering pearl
		{ "titan axe", chance = 8.02 },
		{ "gold ingot", chance = 7.692, count = 2 },
		{ "spiked squelcher", chance = 5.77 },
		{ "knight armor", chance = 4.99 },
		{ "war axe", chance = 2.65 },
		{ "green gem", chance = 2.33 },
		{ "violet gem", chance = 0.83 },
		{ "mastermind shield", chance = 0.8 },
		{ 3019, chance = 0.55 }, -- demonbone amulet
		{ "golden armor", chance = 0.55 },
		{ "heavy mace", chance = 0.4 },
		{ 3481, chance = 0.28 }, -- closed trap
	},

	resists = { physical = 30, energy = -10, earth = 20, fire = 30, ice = 10, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1470 } },
		{ element = "physical", damage = { 0, 780 }, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 70, defense = 60, mitigation = 2.76,
	defenses = {
		{ hastens = { by = 0.52, lasts = 5 }, chance = 15, effect = "red magic" },
		{ heals = { 400, 900 }, chance = 15, effect = "blue magic" },
	},
})
