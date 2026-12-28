monster("Lovely Frazzlemaw", {
	name = "Lonely Frazzlemaw",
	health = 4100, experience = 3400, speed = 200,
	outfit = { look = 594 },
	corpse = 20233,

	says = { "Mwaaaahnducate youuuuuu *gurgle*, mwaaah!", "Mmmwahmwahmwahah, mwaaah!" },
	shouts = { "MMMWAHMWAHMWAHMWAAAAH!" },

	loot = {
		{ 20062, chance = 4.49 }, -- cluster of solace
		{ 20198, chance = 18.56 }, -- frazzle tongue
		{ 3031, count = 100 }, -- gold coin
		{ 239, chance = 14.49, count = 2 }, -- great health potion
		{ 238, chance = 14.81, count = 3 }, -- great mana potion
		{ 3035, count = 7 }, -- platinum coin
		{ 3104, chance = 9.92 }, -- banana skin
		{ 3110, chance = 10.21 }, -- piece of iron
		{ 3111, chance = 10.04 }, -- fishbone
		{ 3114, chance = 12.38 }, -- skull
		{ 3115, chance = 9.51 }, -- bone
		{ 3116, chance = 5.36 }, -- big bone
		{ 3578, chance = 6.78, count = 3 }, -- fish
		{ 3582, chance = 5.96, count = 2 }, -- ham
		{ 5880, chance = 3 }, -- iron ore
		{ 5895, chance = 4.65 }, -- fish fin
		{ 5925, chance = 5.19 }, -- hardened bone
		{ 5951, chance = 10.67 }, -- fish tail
		{ 7404, chance = 0.99 }, -- assassin dagger
		{ 7407, chance = 2.11 }, -- haunted blade
		{ 3265, chance = 3.17 }, -- two handed sword
		{ 7418, chance = 1.03 }, -- nightmare blade
		{ 9058, chance = 2.33 }, -- gold ingot
		{ 10389, chance = 1.6 }, -- sai
		{ 16120, chance = 3 }, -- violet crystal shard
		{ 16123, chance = 15.64 }, -- brown crystal splinter
		{ 16126, chance = 5.23 }, -- red crystal fragment
		{ 20131, chance = 9.64 }, -- remains of a crude dream
		{ 20199, chance = 15.99 }, -- frazzle skin
		{ 3125, chance = 9.43 }, -- remains of a fish
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = 100, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 80 },
		{ element = "physical", damage = { 0, 400 }, chance = 12, radius = 3, effect = "hit area" },
		{ element = "life drain", damage = { 100, 700 }, chance = 13, length = 5, effect = "explosion" },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 400, 600 }, every = 2 }, chance = 16, radius = 2, effect = "stones", missile = "large rock", aim = "target" },
		{ "frazzlemaw paralyze", chance = 15 },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 250, 425 }, chance = 13, effect = "poison hit" },
	},
})
