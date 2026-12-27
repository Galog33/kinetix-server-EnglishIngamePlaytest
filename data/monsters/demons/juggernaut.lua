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
		{ 3019, chance = 0.55 }, -- demonbone amulet
		{ "small ruby", chance = 20, count = 4 },
		{ "gold coin", count = 100 },
		{ "gold coin", count = 100 },
		{ "gold coin", count = 100 },
		{ "gold coin", count = 100 },
		{ "small emerald", chance = 20, count = 5 },
		{ "platinum coin", count = 15 },
		{ "violet gem", chance = 0.83 },
		{ "green gem", chance = 0.869 },
		{ 3039, chance = 13.85 }, -- red gem
		{ "dragon hammer", chance = 9 },
		{ "heavy mace", chance = 0.4 },
		{ "war axe", chance = 0.4 },
		{ "golden armor", chance = 0.55 },
		{ "golden legs", chance = 0.5 },
		{ "knight armor", chance = 4.99 },
		{ "mastermind shield", chance = 0.8 },
		{ 3481, chance = 0.28 }, -- closed trap
		{ "ham", chance = 60, count = 8 },
		{ "soul orb", chance = 33.333 },
		{ "demonic essence", chance = 45.333 },
		{ "flask of demonic blood", chance = 25, count = 4 },
		{ "onyx arrow", chance = 11.111, count = 15 },
		{ "assassin star", chance = 25, count = 10 },
		{ "titan axe", chance = 4.43 },
		{ "spiked squelcher", chance = 7.761 },
		{ "great mana potion", chance = 35 },
		{ "great health potion", chance = 32 },
		{ "skullcracker armor", chance = 0.4 },
		{ "gold ingot", chance = 7.692, count = 2 },
	},

	resists = { physical = 30, energy = -10, earth = 20, fire = 30, ice = 10, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1470 } },
		{ element = "physical", damage = { 0, 780 }, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 70, defense = 60, mitigation = 1.74,
	defenses = {
		{ hastens = { by = 0.52, lasts = 5 }, chance = 15, effect = "red magic" },
		{ heals = { 400, 900 }, chance = 15, effect = "blue magic" },
	},
})
