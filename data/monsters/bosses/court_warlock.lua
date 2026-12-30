-- ASSUMED(15.40): how it attacks, its speed, armor.
monster("Court Warlock", {
	description = "Court Warlock",
	health = 120000, experience = 147000, speed = 150,
	outfit = { look = 1903, addons = 1 },
	corpse = 52696,
	prey = false, reward_boss = true,

	boss = { number = 2741, rank = "archfoe" },

	says = {
		"Oh? Maybe it should get a little more COSY IN HERE!",
		"I welcome you, to witness the spectacular destruction of the outside menace that cost so many of your dear brethren's lives!",
		"Enough of this! Stop gawking and GET OVER THERE TO FINISH IT!",
		"DO I REALLY NEED TO DO EVERYTHING... EEEVERYTHIIING MYSELF!",
		"No, not like this, not without... NOOO!!!",
		"You're just flies in my bed-chamber.",
		"Your medding with my affairs was a grave mistake!",
	},

	loot = {
		{ "platinum coin", chance = 86, count = 50 }, -- ASSUMED(15.40): the chance
		{ "crystal coin", chance = 47 }, -- ASSUMED(15.40): the chance
		{ "ultimate mana potion", chance = 32, count = { 10, 10 } }, -- ASSUMED(15.40): the chance
		{ "ultimate spirit potion", chance = 30, count = { 10, 10 } }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15, count = { 10, 10 } }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1, count = 2 }, -- red gem. ASSUMED(15.40): the chance
		{ "blue gem", chance = 5, count = 2 }, -- ASSUMED(15.40): the chance
		{ "terra hood", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "lightning headband", chance = 3.1 }, -- ASSUMED(15.40): the chance
		{ "magma coat", chance = 1.9 }, -- ASSUMED(15.40): the chance
		{ 52746, chance = 1 }, -- twisted marionette. ASSUMED(15.40): the chance
		{ "spellbook of mind control", chance = 0.73 }, -- ASSUMED(15.40): the chance
		{ "wooden spellbook", chance = 0.42 }, -- ASSUMED(15.40): the chance
		{ 52355, chance = 0.3 }, -- stag spellbook. ASSUMED(15.40): the chance
		{ 52357, chance = 0.3 }, -- stag shield. ASSUMED(15.40): the chance
		{ 52352, chance = 0.3 }, -- stag shinguards. ASSUMED(15.40): the chance
		{ 52356, chance = 0.3 }, -- stag scrolls. ASSUMED(15.40): the chance
		{ 52349, chance = 0.3 }, -- stag robe. ASSUMED(15.40): the chance
		{ 52350, chance = 0.3 }, -- stag plate. ASSUMED(15.40): the chance
		{ 52351, chance = 0.3 }, -- stag legs. ASSUMED(15.40): the chance
		{ 52348, chance = 0.3 }, -- stag helmet. ASSUMED(15.40): the chance
		{ 52354, chance = 0.3 }, -- stag footwraps. ASSUMED(15.40): the chance
		{ 52353, chance = 0.3 }, -- stag boots. ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "death", damage = { 600, 1200 }, chance = 16, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "fire", damage = { 600, 1100 }, chance = 14, length = 6, spread = 3, effect = "fire area" },
		{ element = "energy", damage = { 550, 1000 }, chance = 14, range = 7, effect = "energy area", missile = "energy" },
	},

	armor = 85, defense = 85,
	defenses = {
		{ heals = { 500, 1000 }, chance = 15, effect = "blue magic" },
	},
})
