monster("Scorpion", {
	health = 45, experience = 45, speed = 75,
	outfit = { look = 43 },
	race = "venom",
	corpse = 5988,
	mana = 310, summonable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 43, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Near Thais Troll Cave, Plague Spike, Drefia, Jakundaf Desert, Green Claw Swamp, beneath Folda, Maze of Lost Souls, Plains of Havoc, Venore and Ankrahmun Dragon Lairs, beneath Edron Graveyard, Ancient Temple, Hellgate, Mad Mage Room, Ankrahmun Tombs, Treasure Island, Mal'ouquah, Ramoa, Cyclopolis, Ghostlands, Vengoth, Lion's Rock.",
	},

	prefers = { nearest = 60, random = 40 },
	flees_below = 5,
	avoids = { "fire", "energy" },

	loot = {
		{ "scorpion tail", chance = 4.93 },
	},

	resists = { energy = 20, earth = 100, fire = -10, ice = -10 },

	attacks = {
		{ "melee", damage = { 0, 50 }, over_time = { condition = "poison", total = 340, every = 4 } },
	},

	armor = 14, defense = 5, mitigation = 0.13,
})
