-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Shell Drake", {
	health = 2800, experience = 2900, speed = 90,
	outfit = { look = 1857, body = 80, legs = 86, feet = 78, addons = 3 },
	race = "ink",
	corpse = 51556,

	bestiary = {
		number = 2675, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Crumbling Caverns.",
	},

	distance = 4,

	says = { "Chrrrr!", "Kraaaah!", "Screak!" },

	loot = {
		{ 3035, chance = 73.25, count = 14 }, -- platinum coin
		{ 3031, chance = 43.92, count = 100 }, -- gold coin
		{ "paper plane", chance = 7.56 },
		{ "strong mana potion", chance = 4.74 },
		{ "small enchanted amethyst", chance = 3.47, count = 3 },
		{ "cave turnip", chance = 2.94 },
		{ "violet crystal shard", chance = 2.22 },
		{ "prismatic quartz", chance = 1.99 },
		{ "spiked squelcher", chance = 0.98 },
		{ "blank imbuement scroll", chance = 0.47 },
		{ "warrior's shield", chance = 0.06 },
	},

	resists = { physical = 5, earth = -5, fire = 20, ice = -5, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 120, 300 }, chance = 16, range = 7, radius = 2, effect = "stones", missile = "large rock", aim = "target" },
		{ element = "physical", damage = { 130, 320 }, chance = 12, radius = 3, effect = "groundshaker" },
		{ element = "fire", damage = { 100, 260 }, chance = 16, range = 7, effect = "fire area", missile = "fire" },
	},

	armor = 43, defense = 43, mitigation = 1.65,
})
