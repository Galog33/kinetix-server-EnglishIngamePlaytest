monster("Morshabaal", {
	description = "Morshabaal",
	health = 1000000, experience = 3000000, speed = 530,
	outfit = { look = 1468 },
	corpse = 37704,
	reward_boss = true,

	boss = { number = 2118, rank = "nemesis" },

	retarget = { every = 2, chance = 10 },
	steady = 70,

	says = { "Revenge for my little brother!", "You are starting to annoy me!", "I will restore our family honor!" },

	loot = {
		{ 3043, chance = 60, count = 35 }, -- crystal coin
		{ 3035, count = 69 }, -- Platinum Coin
		{ 23373, chance = 40, count = 100 }, -- Ultimate Mana Potion
		{ 7643, chance = 30, count = 100 }, -- Ultimate Health Potion
		{ 23374, chance = 30, count = 100 }, -- Ultimate Spirit Potion
		{ 37810 }, -- Morshabaal's Extract
		{ 33780 }, -- Watermelon Tourmaline (Pear)
		{ 33779 }, -- Watermelon Tourmaline (Slice)
		{ 32625, chance = 40 }, -- Amber with a Dragonfly
		{ 30054, chance = 20 }, -- Unicorn Figurine
		{ 31323, chance = 20 }, -- Sea Horse Figurine
		{ 37611, chance = 10 }, -- Morshabaal's Mask
		{ 30060, chance = 10 }, -- Giant Emerald
		{ 14112, chance = 10 }, -- Bar of Gold
		{ 37613, chance = 6.666 }, -- Morshabaal's Brain
		{ 37608, chance = 6.666 }, -- Green Demon Armor
		{ 37609, chance = 6.666 }, -- Green Demon Helmet
		{ 37607, chance = 6.666 }, -- Green Demon Legs
		{ 37610, chance = 6.666 }, -- Green Demon Slippers
		{ 30053, chance = 6.666 }, -- Dragon Figurine
		{ 3309, chance = 6.666 }, -- Thunder Hammer
	},

	resists = { energy = 5, fire = 5 },
	immune = { "paralysis", "invisibility", "drunkenness" },

	attacks = {
		{ element = "physical", damage = { 0, 5500 }, chance = 15, length = 8, effect = "white spark" },
		{ element = "ice", damage = { 4000, 30000 }, chance = 15, effect = "ice attack" },
		{ "melee", skill = 200, attack = 250 },
		{ element = "mana drain", damage = { 100, 1000 }, every = 1, chance = 7, range = 7, effect = "poff", missile = "energy" },
		{ drunk = 10, every = 1, chance = 7, range = 7, effect = "energy area", missile = "energy" },
		{ every = 1, chance = 9, range = 7, effect = "energy area", missile = "large rock" }, -- it only shows; the file of Canary says "strength"
		{ element = "life drain", damage = { 400, 700 }, every = 1, chance = 13, radius = 8, effect = "energy loss" },
		{ element = "mana drain", damage = { 400, 700 }, every = 1, chance = 10, radius = 8, effect = "green magic" },
		{ slows = { by = 1, lasts = 60 }, every = 1, chance = 12, radius = 6, effect = "poison area" },
		{ every = 1, chance = 8, radius = 5, effect = "hit area" }, -- it only shows; the file of Canary says "strength"
		{ becomes = { monster = "demon", lasts = 5 }, every = 1, chance = 2, radius = 8, effect = "energy loss" },
		{ becomes = { item = 3058, lasts = 5 }, every = 1, chance = 2, radius = 8, effect = "energy loss" },
		{ element = "fire", damage = { 100, 900 }, every = 1, chance = 34, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "life drain", damage = { 500, 850 }, every = 1, chance = 15, length = 8, effect = "red magic" },
	},

	armor = 160, defense = 160,
	defenses = {
		{ heals = { 5000, 10000 }, every = 1, chance = 15, effect = "blue magic" },
		{ heals = { 2000, 3000 }, every = 1, chance = 25, effect = "blue magic" },
		{ hastens = { by = 1.901, lasts = 5 }, every = 1, chance = 8, effect = "red magic" },
		{ invisible = 10, every = 1, chance = 4, effect = "blue magic" },
		{ invisible = 10, every = 1, chance = 17, effect = "blue magic" },
		{ becomes = { item = 2916, lasts = 7 }, every = 1, chance = 2, effect = "blue magic" },
	},
})
