monster("Drume", {
	description = "Drume",
	health = 80000, experience = 25000, speed = 130,
	outfit = { look = 1317, head = 38, body = 76, legs = 57, feet = 114, addons = 2 },
	corpse = 33973,
	reward_boss = true,

	boss = { number = 1957, rank = "archfoe" },

	retarget = { every = 4, chance = 25 },
	prefers = { nearest = 50, weakest = 20, most_harmful = 20, random = 10 },
	steady = 70,
	avoids = { "energy" },
	side = "lion usurper", fights = { "lion", "player" },

	says = {
		"I've studied the Cobras - I wield the secrets of the snake!",
		"I am a true knight of the lion, you will never defeat the true order!",
		"The Falcons will come to my aid in need!",
	},

	loot = {
		{ "energy bar" },
		{ "platinum coin", count = 5 },
		{ "supreme health potion", chance = 57.831, count = 20 },
		{ "ultimate mana potion", chance = 55.723, count = 20 },
		{ "yellow gem", chance = 35.843, count = 2 },
		{ 3039, chance = 35.542, count = 2 }, -- red gem
		{ "ultimate spirit potion", chance = 31.627, count = 6 },
		{ "royal star", chance = 31.325, count = 100 },
		{ "bullseye potion", chance = 22.59, count = 16 },
		{ "berserk potion", chance = 21.988, count = 10 },
		{ 49271, chance = 21.988, count = 10 }, -- transcendence potion
		{ "blue gem", chance = 21.687, count = 2 },
		{ "mastermind potion", chance = 17.771, count = 10 },
		{ "green gem", chance = 17.47, count = 2 },
		{ 281, chance = 15.06 }, -- giant shimmering pearl (green)
		{ "gold ingot", chance = 13.253 },
		{ "terra rod", chance = 11.145 },
		{ "crystal coin", chance = 10.241 },
		{ "stone skin amulet", chance = 10.241 },
		{ "violet gem", chance = 8.85, count = 2 },
		{ "silver token", chance = 8.735, count = 5 },
		{ "terra legs", chance = 8.735 },
		{ "terra mantle", chance = 7.831 },
		{ "wand of voodoo", chance = 6.024 },
		{ "terra hood", chance = 4.819 },
		{ "terra amulet", chance = 4.518 },
		{ "giant sapphire", chance = 4.217 },
		{ "raw watermelon tourmaline", chance = 3.95 },
		{ "giant ruby", chance = 3.012 },
		{ "underworld rod", chance = 2.41 },
		{ "lion longsword", chance = 0.35 },
		{ "lion spellbook", chance = 0.35 },
		{ "lion spangenhelm", chance = 0.3 },
		{ "lion plate", chance = 0.3 },
		{ "lion shield", chance = 0.3 },
		{ "lion hammer", chance = 0.3 },
		{ "lion axe", chance = 0.3 },
		{ "lion longbow", chance = 0.3 },
		{ "lion wand", chance = 0.3 },
		{ "lion amulet", chance = 0.3 },
		{ "lion rod", chance = 0.3 },
		{ "lion claws", chance = 0.3 },
	},

	resists = { physical = 35, energy = -20, earth = 100, holy = -20, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1100 }, effect = "blood" },
		{ element = "holy", damage = { 850, 1150 }, every = 2.7, chance = 25, length = 8, effect = "holy area" },
		{ element = "death", damage = { 800, 1200 }, every = 3.1, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "death", damage = { 800, 1000 }, every = 3.3, chance = 22, radius = 3, effect = "death area" },
		{ element = "ice", damage = { 700, 900 }, every = 3.7, chance = 24, length = 4, effect = "ice attack" },
		{ "singlecloudchain", damage = { 600, 1100 }, every = 2.1, chance = 34, range = 4 },
	},

	armor = 82, defense = 60,
	defenses = {
		{ heals = { 300, 800 }, every = 4, chance = 40, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "preceptor lazare", every = 8, chance = 10 },
		{ "grand commander soeren", every = 8, chance = 10 },
		{ "grand chaplain gaunder", every = 8, chance = 10 },
	},
})
