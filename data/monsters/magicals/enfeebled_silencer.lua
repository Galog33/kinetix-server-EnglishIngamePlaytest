monster("Enfeebled Silencer", {
	health = 1100, experience = 1100, speed = 165,
	outfit = { look = 585 },
	corpse = 20155,

	bestiary = {
		number = 1443, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist.",
	},

	retarget = { every = 4, chance = 5 },
	avoids = { "fire", "energy", "poison" },
	events = { "ThreatenedDreamsNightmareMonstersDeath" },

	says = { "Prrrroooaaaah!!! PRROAAAH!!", "Hussssssh!!" },
	shouts = { "PRRRROOOOOAAAAAHHHH!!!", "HUUUSSSSSSSSH!!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, chance = 40 }, -- platinum coin
		{ 3049, chance = 1.2 }, -- stealth ring
		{ 3079, chance = 0.5 }, -- boots of haste
		{ 7368, chance = 7.6, count = 10 }, -- assassin star
		{ 7387, chance = 0.8 }, -- diamond sceptre
		{ 7407, chance = 1.6 }, -- haunted blade
		{ 7451, chance = 1 }, -- shadow sceptre
		{ 7454, chance = 1 }, -- glorious axe
		{ 812, chance = 0.96 }, -- terra legs
		{ 813, chance = 0.48 }, -- terra boots
		{ 20200, chance = 4 }, -- silencer claws
		{ "fairy wings", chance = 12 },
	},

	resists = { physical = 5, energy = 15, earth = 60, fire = 30, ice = 15, holy = -25, death = 65 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 70, over_time = { condition = "poison", total = 200, every = 4 } },
		{ "silencer skill reducer", chance = 10, range = 3 },
		{ element = "mana drain", damage = { 40, 90 }, chance = 15, radius = 4, effect = "red magic", missile = "onyx arrow", aim = "target" },
	},

	armor = 44, defense = 20, mitigation = 1.43,
	defenses = {
		{ hastens = { by = 0.45, lasts = 5 }, chance = 15, effect = "red magic" },
		{ heals = { 80, 225 }, chance = 10, effect = "blue magic" },
	},
})
